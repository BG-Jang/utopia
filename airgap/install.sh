#!/usr/bin/env bash
# 폐쇄망 서버에서 실행: 번들을 풀어 둔 디렉터리 안에서
#
#   sudo ./install.sh                  # /opt/utopia 에 설치(또는 업그레이드)하고 기동
#   sudo ./install.sh --target /srv/utopia
#   sudo ./install.sh --no-start       # 이미지 로드·파일 배치만
#
# 같은 명령으로 업그레이드도 된다: 새 번들을 풀고 다시 실행하면
# 대상 디렉터리의 .env, data/, ollama/ 와 DB 볼륨은 그대로 두고 이미지와 compose 파일만 바꾼다.
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="/opt/utopia"
START=1
VERIFY=1

while [ $# -gt 0 ]; do
  case "$1" in
    --target) TARGET="$2"; shift 2 ;;
    --no-start) START=0; shift ;;
    --skip-verify) VERIFY=0; shift ;;
    -h|--help) sed -n '2,10p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) echo "알 수 없는 옵션: $1" >&2; exit 2 ;;
  esac
done

log() { printf '\n==> %s\n' "$*"; }
die() { echo "오류: $*" >&2; exit 1; }

# ---- 사전 점검 ----
command -v docker >/dev/null || die "docker가 설치돼 있지 않습니다. (폐쇄망용 docker 설치는 README의 '사전 준비' 참고)"
docker info >/dev/null 2>&1 || die "docker 데몬에 연결할 수 없습니다. 'systemctl start docker' 또는 root/docker 그룹 권한을 확인하세요."
if docker compose version >/dev/null 2>&1; then
  COMPOSE=(docker compose)
elif command -v docker-compose >/dev/null; then
  COMPOSE=(docker-compose)
else
  die "docker compose 플러그인(v2)이 필요합니다."
fi

host_arch="$(docker info -f '{{.Architecture}}' 2>/dev/null || uname -m)"
bundle_platform="$(sed -n 's/^platform: *//p' "$SRC/MANIFEST.txt" 2>/dev/null || true)"
case "$host_arch" in x86_64|amd64) host_arch=amd64 ;; aarch64|arm64) host_arch=arm64 ;; esac
if [ -n "$bundle_platform" ] && [ "linux/$host_arch" != "$bundle_platform" ]; then
  die "이 서버는 linux/$host_arch 인데 번들은 $bundle_platform 용입니다. 맞는 번들로 다시 만드세요(bundle.sh --platform)."
fi

if [ "$VERIFY" = 1 ]; then
  log "체크섬 확인"
  (cd "$SRC" && sha256sum -c --quiet SHA256SUMS) || die "SHA256SUMS 불일치 - 반입 중 파일이 손상됐을 수 있습니다."
  echo "OK"
fi

# ---- 이미지 로드 ----
for f in app db ollama; do
  if [ -f "$SRC/images/$f.tar.gz" ]; then
    log "이미지 로드: images/$f.tar.gz"
    gunzip -c "$SRC/images/$f.tar.gz" | docker load
  fi
done

# ---- 파일 배치 ----
log "설치 위치: $TARGET"
mkdir -p "$TARGET/data"
cp "$SRC/docker-compose.yml" "$SRC/init-app-role.sh" "$SRC/README.md" "$SRC/MANIFEST.txt" "$SRC/.env.example" "$TARGET/"
# postgres 엔트리포인트가 source 하든 실행하든 읽을 수 있어야 한다
chmod 0755 "$TARGET/init-app-role.sh"

rand() {
  if command -v openssl >/dev/null; then openssl rand -hex 24
  else head -c 24 /dev/urandom | od -An -tx1 | tr -d ' \n'; fi
}

# KEY=VALUE 를 .env 에 넣거나 바꾼다 (주석 처리된 같은 키도 교체)
set_env() {
  local key="$1" val="$2" file="$TARGET/.env"
  if grep -qE "^#? *${key}=" "$file"; then
    # 구분자로 | 사용: 값에 / 가 들어갈 수 있다 (URL)
    sed -i -E "s|^#? *${key}=.*|${key}=${val}|" "$file"
  else
    printf '%s=%s\n' "$key" "$val" >> "$file"
  fi
}
get_env() { sed -n -E "s/^${1}=(.*)$/\1/p" "$TARGET/.env" | tail -1; }

if [ ! -f "$TARGET/.env" ]; then
  log ".env 생성 (무작위 비밀번호)"
  cp "$SRC/.env.example" "$TARGET/.env"
  chmod 600 "$TARGET/.env"
  dbpw="$(rand)"; apppw="$(rand)"
  set_env UTOPIA_DB_PASSWORD "$dbpw"
  set_env UTOPIA_APP_DB_PASSWORD "$apppw"
  set_env UTOPIA_DATABASE_URL "postgres://utopia_app:${apppw}@db:5432/utopia"
  set_env UTOPIA_MIGRATION_URL "postgres://utopia:${dbpw}@db:5432/utopia"
else
  log "기존 .env 유지 - 이미지 태그만 이번 번들 값으로 갱신"
  for k in UTOPIA_IMAGE UTOPIA_DB_IMAGE OLLAMA_IMAGE; do
    v="$(sed -n -E "s/^${k}=(.*)$/\1/p" "$SRC/.env.example")"
    [ -n "$v" ] && set_env "$k" "$v"
  done
  [ -n "$(get_env UTOPIA_DB_PASSWORD)" ] || die "$TARGET/.env 에 UTOPIA_DB_PASSWORD 가 비어 있습니다."
fi

# ---- Ollama 모델 ----
PROFILE_ARGS=()
if docker image inspect "$(get_env OLLAMA_IMAGE)" >/dev/null 2>&1 && [ -f "$SRC/images/ollama.tar.gz" -o -d "$TARGET/ollama" ]; then
  PROFILE_ARGS=(--profile llm)
  mkdir -p "$TARGET/ollama"
  if [ -f "$SRC/images/ollama-models.tar.gz" ]; then
    log "Ollama 모델 풀기 -> $TARGET/ollama (기존 모델은 유지, 같은 파일은 덮어씀)"
    tar -C "$TARGET/ollama" -xzf "$SRC/images/ollama-models.tar.gz"
  fi
fi

[ "$START" = 1 ] || { log "--no-start: 기동은 건너뜁니다. 나중에: cd $TARGET && ${COMPOSE[*]} ${PROFILE_ARGS[*]} up -d"; exit 0; }

# ---- 기동 ----
log "기동"
cd "$TARGET"
"${COMPOSE[@]}" ${PROFILE_ARGS[@]+"${PROFILE_ARGS[@]}"} up -d --remove-orphans

bind="$(get_env UTOPIA_APP_BIND)"; port="${bind##*:}"; port="${port:-1516}"
url="http://127.0.0.1:${port}/api/v1/health"
log "헬스체크: $url"
ok=""
for _ in $(seq 1 60); do
  if command -v curl >/dev/null; then body="$(curl -sf -m 3 "$url" 2>/dev/null || true)"
  else body="$(wget -qO- -T 3 "$url" 2>/dev/null || true)"; fi
  case "$body" in *'"status":"ok"'*) ok=1; break ;; esac
  sleep 2
done

if [ -z "$ok" ]; then
  echo "앱이 2분 안에 정상 응답하지 않았습니다. 로그:" >&2
  "${COMPOSE[@]}" logs --tail 80 app >&2 || true
  exit 1
fi

cat <<EOF

설치 완료.
  - 웹 UI:   http://<이 서버 주소>:${port}   (첫 가입 계정이 관리자)
  - 설정:    $TARGET/.env   (비밀번호 포함, 권한 600)
  - 데이터:  $TARGET/data + docker 볼륨 utopia_dbdata  (백업 대상)
  - 다음:    관리 → 모델에서 채팅/임베딩 엔드포인트를 폐쇄망 내부 LLM으로 지정
EOF
if [ ${#PROFILE_ARGS[@]} -gt 0 ]; then
  echo "            (번들 Ollama 사용 시 Base URL: http://ollama:11434/v1)"
  "${COMPOSE[@]}" ${PROFILE_ARGS[@]+"${PROFILE_ARGS[@]}"} exec -T ollama ollama list 2>/dev/null || true
fi
