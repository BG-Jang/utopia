#!/usr/bin/env bash
# 인터넷이 되는 PC에서 실행: 폐쇄망 반입용 번들(tar.gz) 하나를 만든다.
#
#   ./airgap/bundle.sh                       # ghcr 사전 빌드 이미지로 (amd64)
#   ./airgap/bundle.sh --build               # 현재 소스로 이미지를 직접 빌드
#   ./airgap/bundle.sh --platform linux/arm64
#   ./airgap/bundle.sh --with-ollama --ollama-models "qwen2.5:7b bge-m3"
#
# 결과물: dist-airgap/utopia-airgap-<버전>-<arch>.tar.gz (+ .sha256)
# 이 파일 하나와 airgap/README.md만 반입하면 된다.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
HERE="$ROOT/airgap"

PLATFORM="linux/amd64"
BUILD=0
APP_IMAGE=""
DB_IMAGE="pgvector/pgvector:pg16"
WITH_OLLAMA=0
OLLAMA_IMAGE="ollama/ollama:latest"
OLLAMA_MODELS=""
OUT_DIR="$ROOT/dist-airgap"
VERSION=""

usage() {
  sed -n '2,10p' "$0" | sed 's/^# \{0,1\}//'
  cat <<'EOF'

옵션:
  --platform <p>        linux/amd64(기본) 또는 linux/arm64. 폐쇄망 서버 CPU에 맞춘다.
  --build               ghcr 이미지 대신 현재 소스로 빌드 (docker buildx 필요)
  --app-image <img>     사용할 앱 이미지 지정 (기본: docker-compose.yml의 기본값)
  --db-image <img>      DB 이미지 (기본: pgvector/pgvector:pg16)
  --with-ollama         Ollama(로컬 LLM) 이미지 포함
  --ollama-image <img>  Ollama 이미지 (기본: ollama/ollama:latest)
  --ollama-models "<m>" 미리 받아 둘 모델 목록(공백 구분). --with-ollama를 함께 켠다.
  --version <v>         번들 파일 이름에 쓸 버전 (기본: 이미지 태그 또는 git 커밋)
  --out <dir>           출력 디렉터리 (기본: dist-airgap/)
EOF
}

while [ $# -gt 0 ]; do
  case "$1" in
    --platform) PLATFORM="$2"; shift 2 ;;
    --build) BUILD=1; shift ;;
    --app-image) APP_IMAGE="$2"; shift 2 ;;
    --db-image) DB_IMAGE="$2"; shift 2 ;;
    --with-ollama) WITH_OLLAMA=1; shift ;;
    --ollama-image) OLLAMA_IMAGE="$2"; shift 2 ;;
    --ollama-models) OLLAMA_MODELS="$2"; WITH_OLLAMA=1; shift 2 ;;
    --version) VERSION="$2"; shift 2 ;;
    --out) OUT_DIR="$2"; shift 2 ;;
    -h|--help) usage; exit 0 ;;
    *) echo "알 수 없는 옵션: $1" >&2; usage; exit 2 ;;
  esac
done

case "$PLATFORM" in
  linux/amd64) ARCH=amd64 ;;
  linux/arm64) ARCH=arm64 ;;
  *) echo "지원하지 않는 플랫폼: $PLATFORM (linux/amd64 | linux/arm64)" >&2; exit 2 ;;
esac

command -v docker >/dev/null || { echo "docker가 필요합니다." >&2; exit 1; }
docker info >/dev/null 2>&1 || { echo "docker 데몬에 연결할 수 없습니다. Docker를 먼저 실행하세요." >&2; exit 1; }

log() { printf '\n==> %s\n' "$*"; }

# ---- 앱 이미지 결정 ----
if [ "$BUILD" = 1 ]; then
  sha="$(git -C "$ROOT" rev-parse --short HEAD 2>/dev/null || echo local)"
  APP_IMAGE="${APP_IMAGE:-utopia:airgap-$sha}"
  log "소스로 앱 이미지 빌드: $APP_IMAGE ($PLATFORM) - Rust release 빌드라 수십 분 걸릴 수 있습니다"
  docker buildx build --platform "$PLATFORM" --load \
    -f "$ROOT/docker/Dockerfile" -t "$APP_IMAGE" "$ROOT"
elif [ -z "$APP_IMAGE" ]; then
  # docker-compose.yml에 박힌 기본값(=README가 약속한 버전)을 그대로 쓴다
  APP_IMAGE="$(sed -n 's/.*image: \${UTOPIA_IMAGE:-\([^}]*\)}.*/\1/p' "$ROOT/docker-compose.yml" | head -1)"
  [ -n "$APP_IMAGE" ] || { echo "docker-compose.yml에서 앱 이미지 기본값을 못 찾았습니다. --app-image로 지정하세요." >&2; exit 1; }
fi

if [ -z "$VERSION" ]; then
  VERSION="${APP_IMAGE##*:}"
fi

pull() {
  log "이미지 받기: $1 ($PLATFORM)"
  docker pull --platform "$PLATFORM" "$1"
}

[ "$BUILD" = 1 ] || pull "$APP_IMAGE"
pull "$DB_IMAGE"
[ "$WITH_OLLAMA" = 1 ] && pull "$OLLAMA_IMAGE"

# 받은 이미지가 정말 요청한 아키텍처인지 확인 (멀티아키 캐시에서 다른 게 남아 있는 경우 방지)
check_arch() {
  local got
  got="$(docker image inspect -f '{{.Os}}/{{.Architecture}}' "$1")"
  if [ "$got" != "$PLATFORM" ]; then
    echo "이미지 $1 의 플랫폼이 $got 입니다 (요청: $PLATFORM)." >&2
    exit 1
  fi
}
check_arch "$APP_IMAGE"; check_arch "$DB_IMAGE"
[ "$WITH_OLLAMA" = 1 ] && check_arch "$OLLAMA_IMAGE"

# ---- 스테이징 ----
NAME="utopia-airgap-${VERSION}-${ARCH}"
STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT
PKG="$STAGE/$NAME"
mkdir -p "$PKG/images" "$PKG/data"

save() {
  local img="$1" file="$2"
  log "이미지 저장: $img -> images/$file"
  docker save "$img" | gzip -1 > "$PKG/images/$file"
}
save "$APP_IMAGE" app.tar.gz
save "$DB_IMAGE" db.tar.gz
[ "$WITH_OLLAMA" = 1 ] && save "$OLLAMA_IMAGE" ollama.tar.gz

# ---- Ollama 모델 미리 받기 ----
if [ "$WITH_OLLAMA" = 1 ] && [ -n "$OLLAMA_MODELS" ]; then
  log "Ollama 모델 받기: $OLLAMA_MODELS"
  mkdir -p "$STAGE/ollama-home"
  cname="utopia-bundle-ollama-$$"
  # Windows(Git Bash)에서 경로 변환이 꼬이지 않도록 named volume을 쓴 뒤 복사한다
  vol="utopia-bundle-ollama-$$"
  docker volume create "$vol" >/dev/null
  cleanup_ollama() { docker rm -f "$cname" >/dev/null 2>&1 || true; docker volume rm "$vol" >/dev/null 2>&1 || true; }
  trap 'cleanup_ollama; rm -rf "$STAGE"' EXIT
  docker run -d --name "$cname" --platform "$PLATFORM" -v "$vol:/root/.ollama" "$OLLAMA_IMAGE" >/dev/null
  for _ in $(seq 1 30); do
    if docker exec "$cname" ollama list >/dev/null 2>&1; then break; fi
    sleep 1
  done
  for m in $OLLAMA_MODELS; do
    log "  ollama pull $m"
    docker exec "$cname" ollama pull "$m"
  done
  docker exec "$cname" ollama list
  docker stop "$cname" >/dev/null
  # 모델 디렉터리를 tar로 꺼낸다 (권한·심볼릭 링크 보존)
  docker run --rm -v "$vol:/src:ro" --entrypoint tar "$OLLAMA_IMAGE" -C /src -czf - . > "$PKG/images/ollama-models.tar.gz"
  cleanup_ollama
fi

# ---- 설정/스크립트 ----
cp "$HERE/docker-compose.airgap.yml" "$PKG/docker-compose.yml"
cp "$HERE/install.sh" "$HERE/README.md" "$PKG/"
cp "$ROOT/docker/init-app-role.sh" "$PKG/init-app-role.sh"
sed -e "s#__UTOPIA_IMAGE__#${APP_IMAGE}#" \
    -e "s#__UTOPIA_DB_IMAGE__#${DB_IMAGE}#" \
    -e "s#__OLLAMA_IMAGE__#${OLLAMA_IMAGE}#" \
    "$HERE/env.airgap.example" > "$PKG/.env.example"
chmod +x "$PKG/install.sh"

cat > "$PKG/MANIFEST.txt" <<EOF
bundle:    $NAME
created:   $(date -u +%Y-%m-%dT%H:%M:%SZ)
platform:  $PLATFORM
source:    $(git -C "$ROOT" rev-parse HEAD 2>/dev/null || echo unknown)
app:       $APP_IMAGE ($(docker image inspect -f '{{.Id}}' "$APP_IMAGE"))
db:        $DB_IMAGE ($(docker image inspect -f '{{.Id}}' "$DB_IMAGE"))
EOF
if [ "$WITH_OLLAMA" = 1 ]; then
  echo "ollama:    $OLLAMA_IMAGE ($(docker image inspect -f '{{.Id}}' "$OLLAMA_IMAGE"))" >> "$PKG/MANIFEST.txt"
  echo "models:    ${OLLAMA_MODELS:-(없음)}" >> "$PKG/MANIFEST.txt"
fi

(cd "$PKG" && find . -type f ! -name SHA256SUMS -print0 | sort -z | xargs -0 sha256sum > SHA256SUMS)

# ---- 묶기 ----
mkdir -p "$OUT_DIR"
OUT="$OUT_DIR/$NAME.tar.gz"
log "번들 생성: $OUT"
tar -C "$STAGE" -cf - "$NAME" | gzip -1 > "$OUT"
(cd "$OUT_DIR" && sha256sum "$NAME.tar.gz" > "$NAME.tar.gz.sha256")

echo
cat "$PKG/MANIFEST.txt"
echo
echo "완료: $OUT ($(du -h "$OUT" | cut -f1))"
echo "반입 후 서버에서:  tar xzf $NAME.tar.gz && cd $NAME && sudo ./install.sh"
