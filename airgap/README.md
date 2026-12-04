# Utopia 폐쇄망(airgap) 배포

인터넷이 되는 PC에서 **번들 하나**를 만들어 반입하고, 폐쇄망 서버에서 `install.sh` 한 번으로 설치·업그레이드합니다.

```
[인터넷 PC]  ./airgap/bundle.sh  ──►  utopia-airgap-<버전>-<arch>.tar.gz  ──(반입)──►  [폐쇄망 서버]  sudo ./install.sh
```

## 번들에 들어가는 것

| 파일 | 내용 |
|---|---|
| `images/app.tar.gz` | Utopia 앱 이미지 (Rust 서버 + 웹 UI, 글꼴 포함) |
| `images/db.tar.gz` | PostgreSQL 16 + pgvector |
| `images/ollama.tar.gz`, `images/ollama-models.tar.gz` | (선택) 로컬 LLM 런타임과 모델 |
| `docker-compose.yml` | 폐쇄망용 compose (`pull_policy: never`, 외부 레지스트리 접근 없음) |
| `.env.example`, `init-app-role.sh`, `install.sh` | 설정 템플릿, DB 제한 계정 생성, 설치 스크립트 |
| `MANIFEST.txt`, `SHA256SUMS` | 이미지 ID·소스 커밋 기록, 무결성 검증용 |

런타임에 외부로 나가는 요청은 없습니다. 토크나이저와 온톨로지 팩은 바이너리에 내장돼 있고, LLM·임베딩은 관리 화면에서 지정한 내부 엔드포인트로만 호출합니다.

> **글꼴 관련 주의.** 이 브랜치는 웹 UI 글꼴을 Google Fonts 대신 번들에 포함하도록 바꿨습니다. 이 변경은 `--build`로 만든 이미지에만 들어갑니다. 공개 릴리스 이미지(`ghcr.io/deeplethe/utopia:0.1.0-rc9` 등)는 여전히 브라우저가 `fonts.googleapis.com`을 요청합니다. 기능에는 문제가 없고 대체 글꼴로 표시되지만, 방화벽이 응답 없이 패킷을 버리는 망에서는 첫 화면이 타임아웃까지 늦게 뜰 수 있습니다. 폐쇄망 운영에는 `--build`를 권장합니다.

## 1. 번들 만들기 (인터넷 PC)

필요: Docker (Windows는 Docker Desktop + Git Bash/WSL), 디스크 여유 5 GB 이상(모델 포함 시 그만큼 추가).

```bash
# 공개 릴리스 이미지로 (서버가 x86-64일 때)
./airgap/bundle.sh

# 서버가 ARM64(Graviton, Kunpeng 등)일 때
./airgap/bundle.sh --platform linux/arm64

# 수정한 소스로 직접 빌드해서 (Rust release 빌드, 수십 분)
./airgap/bundle.sh --build

# 로컬 LLM까지 함께 (채팅 모델 + 임베딩 모델)
./airgap/bundle.sh --with-ollama --ollama-models "qwen2.5:7b bge-m3"
```

결과: `dist-airgap/utopia-airgap-<버전>-<arch>.tar.gz` 와 `.sha256`. 이 두 파일을 반입합니다.

> 서버 CPU 아키텍처를 반드시 맞추세요. 서버에서 `uname -m` → `x86_64`면 기본값, `aarch64`면 `--platform linux/arm64`. `install.sh`가 불일치를 감지하면 설치를 중단합니다.

## 2. 설치 (폐쇄망 서버)

### 사전 준비

- Linux + Docker Engine 20.10+ 와 Compose v2 플러그인 (`docker compose version`으로 확인)
- 폐쇄망 서버에 Docker가 없다면 인터넷 PC에서 [정적 바이너리](https://download.docker.com/linux/static/stable/)나 OS 패키지(rpm/deb)와 `docker-compose-plugin`을 받아 함께 반입합니다.
- 메모리 4 GB 이상 권장 (Ollama 사용 시 모델 크기만큼 추가, 7B 모델 ≈ 8 GB)

### 설치

```bash
sha256sum -c utopia-airgap-*.tar.gz.sha256      # 반입 파일 확인
tar xzf utopia-airgap-*.tar.gz
cd utopia-airgap-*/
sudo ./install.sh                                # 기본 위치 /opt/utopia
```

`install.sh`가 하는 일:

1. 서버 아키텍처와 번들 플랫폼 비교, `SHA256SUMS` 검증
2. `docker load`로 이미지 적재
3. `/opt/utopia`에 compose 파일 배치, 처음이면 `.env` 생성 — DB 비밀번호와 **제한 권한 앱 계정(utopia_app)** 비밀번호를 무작위로 채움
4. `docker compose up -d` 후 `/api/v1/health` 응답 확인

옵션: `--target <dir>` 설치 위치 변경, `--no-start` 적재·배치만, `--skip-verify` 체크섬 생략.

### 첫 설정

1. 브라우저로 `http://<서버>:1516` 접속, 회원가입 → **첫 계정이 관리자**
2. **관리 → 모델**에서 채팅·임베딩 엔드포인트 지정 (OpenAI 호환이면 어떤 서버든 가능)
   - 번들 Ollama: Base URL `http://ollama:11434/v1`, 모델명은 번들에 넣은 이름(예: `qwen2.5:7b`, `bge-m3`)
   - 사내 vLLM 등: `http://<내부 주소>:<포트>/v1`
3. 일반 가입을 막으려면 `.env`에 `UTOPIA_OPEN_REGISTRATION=false` 후 `docker compose up -d`

스캔 PDF·이미지 OCR(MinerU)과 음성 전사도 내부에 띄운 서비스 주소를 관리 → 모델에 넣으면 됩니다. Volcengine Ark, Google Drive, GitHub/Jira 클라우드 같은 외부 SaaS 연동은 폐쇄망에서는 쓸 수 없습니다(사내 GitLab/Jira/WebDAV/S3 호환 저장소는 가능).

## 3. 업그레이드

인터넷 PC에서 새 번들을 만들어 반입한 뒤, **같은 명령**을 다시 실행합니다.

```bash
tar xzf utopia-airgap-<새 버전>-amd64.tar.gz && cd utopia-airgap-<새 버전>-amd64
sudo ./install.sh
```

`.env`, `data/`, `ollama/`, DB 볼륨은 그대로 두고 이미지 태그와 compose 파일만 바뀝니다. DB 마이그레이션은 앱이 기동하면서 자동으로 수행합니다. 업그레이드 전에 아래 백업을 먼저 하세요.

## 4. 운영

```bash
cd /opt/utopia
docker compose ps
docker compose logs -f app
docker compose restart app
docker compose --profile llm up -d      # Ollama를 쓰는 경우 llm 프로필을 붙여야 함께 관리됨
```

### 백업 / 복구

백업 대상은 **DB + `data/` 디렉터리** 두 가지입니다(`data/secret.key`가 없으면 저장된 API 키·연결 정보를 복호화할 수 없습니다).

```bash
cd /opt/utopia
docker compose exec -T db pg_dump -U utopia -Fc utopia > backup-$(date +%F).dump
tar czf data-$(date +%F).tar.gz data .env
```

복구:

```bash
docker compose stop app
docker compose exec -T db pg_restore -U utopia -d utopia --clean --if-exists < backup-YYYY-MM-DD.dump
tar xzf data-YYYY-MM-DD.tar.gz
docker compose start app
```

### 비밀번호 변경

DB 비밀번호는 볼륨이 처음 만들어질 때만 반영됩니다. 이후 바꾸려면 DB 안에서도 바꿔야 합니다.

```bash
docker compose exec db psql -U utopia -c "ALTER USER utopia PASSWORD '<새 비밀번호>'"
# .env의 UTOPIA_DB_PASSWORD와 UTOPIA_MIGRATION_URL을 같은 값으로 수정 후
docker compose up -d
```

### HTTPS

폐쇄망 내부 리버스 프록시(nginx 등)에서 TLS를 종료하고 `127.0.0.1:1516`으로 넘기는 구성을 권장합니다. 그 경우 `.env`에서 `UTOPIA_APP_BIND=127.0.0.1:1516`으로 앱 포트를 루프백에만 열고, 프록시가 `X-Forwarded-Proto`를 보내도록 설정하세요. 채팅 응답이 스트리밍(SSE)이므로 프록시 버퍼링은 꺼야 합니다(`proxy_buffering off;`).

## 문제 해결

| 증상 | 확인 |
|---|---|
| `pull access denied` / `manifest unknown` | 이미지가 적재되지 않음. `docker images`로 `.env`의 `UTOPIA_IMAGE` 태그가 있는지 확인 후 `install.sh` 재실행 |
| `exec format error` | 아키텍처 불일치. 서버에 맞는 `--platform`으로 번들 재생성 |
| `dependency db failed to start` | `docker compose logs db`. `init-app-role.sh` 권한(0755)과 디스크 여유 확인 |
| 채팅·추출이 동작하지 않음 | 관리 → 모델의 엔드포인트가 앱 컨테이너에서 닿는지: `docker compose exec app getent hosts <호스트>` |
| 헬스체크 시간 초과 | `docker compose logs app`. 첫 기동 시 마이그레이션이 길어질 수 있음 |
