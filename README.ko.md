<div align="center">

<img src="assets/banner.webp" alt="Utopia" width="820">

</div>

# Utopia

<div align="center">

[철학](#철학) · [빠른 시작](#빠른-시작) · [기능](#기능) · [로드맵](#로드맵)

[![Stars](https://img.shields.io/github/stars/deeplethe/utopia?style=flat-square&label=STARS&labelColor=161B22&color=FFC220&logo=github&logoColor=FFFFFF)](https://github.com/deeplethe/utopia/stargazers)
[![License](https://img.shields.io/badge/LICENSE-APACHE%202.0-3FB950?style=flat-square&labelColor=161B22)](LICENSE)
[![Rust](https://img.shields.io/badge/BUILT%20WITH-RUST-F74C00?style=flat-square&labelColor=161B22&logo=rust&logoColor=FFFFFF)](https://www.rust-lang.org)

[![Official site](https://img.shields.io/badge/OFFICIAL-UTOPIA.BI-FFFFFF?style=flat-square&labelColor=161B22&logo=safari&logoColor=FFFFFF)](https://utopia.bi)
[![Container](https://img.shields.io/badge/GHCR-DEEPLETHE%2FUTOPIA-2496ED?style=flat-square&labelColor=161B22&logo=docker&logoColor=FFFFFF)](https://github.com/deeplethe/utopia/pkgs/container/utopia)
[![Discussions](https://img.shields.io/badge/DISCUSSIONS-8957E5?style=flat-square&labelColor=161B22&logo=data:image/svg%2Bxml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxNiIgaGVpZ2h0PSIxNiIgZmlsbD0iI0ZGRkZGRiIgY2xhc3M9ImJpIGJpLWNoYXQtZG90cy1maWxsIiB2aWV3Qm94PSIwIDAgMTYgMTYiPgogIDxwYXRoIGQ9Ik0xNiA4YzAgMy44NjYtMy41ODIgNy04IDdhOSA5IDAgMCAxLTIuMzQ3LS4zMDZjLS41ODQuMjk2LTEuOTI1Ljg2NC00LjE4MSAxLjIzNC0uMi4wMzItLjM1Mi0uMTc2LS4yNzMtLjM2Mi4zNTQtLjgzNi42NzQtMS45NS43Ny0yLjk2NkMuNzQ0IDExLjM3IDAgOS43NiAwIDhjMC0zLjg2NiAzLjU4Mi03IDgtN3M4IDMuMTM0IDggN001IDhhMSAxIDAgMSAwLTIgMCAxIDEgMCAwIDAgMiAwbTQgMGExIDEgMCAxIDAtMiAwIDEgMSAwIDAgMCAyIDBtMyAxYTEgMSAwIDEgMCAwLTIgMSAxIDAgMCAwIDAgMiIvPgo8L3N2Zz4%3D)](https://github.com/deeplethe/utopia/discussions)
[![Built by DeepLethe](https://img.shields.io/badge/BUILT%20BY-DEEPLETHE-2D333B?style=flat-square&labelColor=161B22)](https://github.com/deeplethe)
[![English](https://img.shields.io/badge/LANG-ENGLISH-DA3633?style=flat-square&labelColor=161B22)](README.md)
[![中文](https://img.shields.io/badge/LANG-%E4%B8%AD%E6%96%87-DA3633?style=flat-square&labelColor=161B22)](README.zh-CN.md)

<a href="https://trendshift.io/repositories/159739?utm_source=trendshift-badge&amp;utm_medium=badge&amp;utm_campaign=badge-trendshift-159739" target="_blank" rel="noopener noreferrer"><img src="https://trendshift.io/api/badge/trendshift/repositories/159739/daily?language=Python" alt="deeplethe%2Futopia | Trendshift" width="250" height="55"/></a>  <a href="https://trendshift.io/repositories/159739?utm_source=trendshift-badge&amp;utm_medium=badge&amp;utm_campaign=badge-trendshift-159739" target="_blank" rel="noopener noreferrer"><img src="https://trendshift.io/api/badge/trendshift/repositories/159739/weekly?language=Python&v=2" alt="deeplethe%2Futopia | Trendshift" width="250" height="55"/></a>

</div>

**[DeepLethe](https://deeplethe.com)가 만든 엔터프라이즈 월드 모델.** 수동적으로 학습하고 스스로를 거버넌스하는, 지식 엔지니어링을 위한 최초의 오픈 기반 계층입니다. 지식 그래프나 벡터 스토어가 현재의 지식을 담아두는 데 힘쓴다면, Utopia는 시간 인식과 온톨로지를 가장 아래 계층에 둡니다. 자료가 들어올수록 지식 체계가 진화하고, 충돌 탐지·추론·의사결정은 모두 그 온톨로지 위에서 실행됩니다. 오프라인으로 배포할 수 있어, 기업은 자신이 통제하는 하드웨어 위에 지식 기반, 에이전트가 신뢰할 수 있는 의사결정 코어, 그리고 컴플라이언스 감사 추적을 갖출 수 있습니다.

> 참고: 이 프로젝트가 Palantir의 오픈소스 버전으로 소개되지 않기를 바랍니다. Utopia는 **지식 거버넌스에서 출발해 신뢰할 수 있는 의사결정과 시뮬레이션까지 아래에서부터 쌓아 올린, 엔터프라이즈 인텔리전스로 가는 또 다른 길**입니다.

---

<!-- Video: drop an mp4 into any issue/PR comment box, GitHub returns a
     https://github.com/user-attachments/assets/xxx link,
     paste that link on its own line here and it renders as a player. -->

<div align="center">

https://github.com/user-attachments/assets/aa226443-75de-437e-bd80-88e592ed8457

</div>

---

## 철학

우리는 이 프로젝트에 다소 낭만적인 이름, **Utopia**를 붙였습니다. 프톨레마이오스의 천동설은 아주 오랫동안 진리로 받아들여졌지만, 코페르니쿠스, 케플러, 갈릴레오, 뉴턴을 거치며 한 걸음씩 반증되었습니다. 돌이켜 보면 우리가 간직하는 것은 지동설이 옳았다는 결론만이 아니라, 그 역사가 펼쳐진 과정 그 자체입니다.

기존의 벡터 스토어와 지식 그래프가 현재의 지식을 정확히 담는 데 힘쓴다면, Utopia의 출발점이 된 목표 중 하나는 이해가 바뀌어 온 전 과정을 기록하는 것입니다. 이를 엔지니어링으로 구현한 것이 **이중 시간(bitemporal) 지식 그래프**입니다. 나중에 어떤 결정을 검토할 때, 시스템은 그 결정이 거쳐 온 전체 과정과 근거를 제시할 수 있습니다. 이것이 실제로 통하도록 우리는 기업 기록, 교육, 금융, 법률, 연구에 걸친 공개 코퍼스를 대상으로 오랫동안 반복 개선해 왔습니다. 시간성은 한 측면일 뿐입니다. 지식을 어떻게 받아들이는지, 미래를 어떻게 추론하는지, 논리가 행동을 어떻게 제한하는지는 [utopia.bi/philosophy](https://utopia.bi/philosophy)를 참고하세요.

## 사용 사례

Utopia가 무엇을 위한 것인지, 누군가 가져오는 질문의 형태로 정리했습니다. 별도 표시가 없으면 모두 현재 사용 가능하며, 각각 채팅 모델 설정이 필요하고, 판단이 애매한 경우는 Review에서 사람에게 넘깁니다.

| 누가, 무엇을 | 입력 | 질문과 돌아오는 답 | 검색이나 RAG 대비 이 기반이 더하는 것 |
|---|---|---|---|
| **계약 체인.** 여러 차례 수정된 기본 계약을 다루는 법무 또는 구매 담당. | PDF 또는 Word 형식의 계약서와 수정 계약서들. | *2024년 3월 15일에 적용된 지급 조건은 무엇이었고, 당사자는 누구였나?* 그 날짜에 유효했던 조건, 그 조건이 나온 수정 계약, 해당 문장. | 각 사실은 언제 유효했는지와 어디에서 언급되었는지를 함께 가집니다. 이후의 수정 계약은 이전 조건을 덮어쓰지 않고 종료시킵니다. [contracts 코퍼스](scripts/bench/corpora/contracts/README.md)가 바로 이 시나리오이며, 답해야 할 질문들이 포함되어 있습니다. |
| **누가 언제 무엇을 맡았나.** 인수인계, 정정, 재작성 등 변화가 생기는 HR·재무·연구 기록. | 작성된 시점의 날짜가 붙은 공지, 회의록, 공시 자료. | *2023년 2분기에 프로젝트 X를 이끈 사람은 누구이며, 당시 우리는 그에 대해 무엇을 알고 있었나?* 해당 기간의 담당자, 그리고 별도로 그 시점에 기반이 알고 있던 내용. | 두 개의 시계: 어떤 일이 사실이었던 시점과, 기반이 그것을 알게 된 시점. 정정 기록은 대체한 이전 기록과 연결됩니다. [temporal QA 벤치](scripts/bench/README.md)가 이를 측정합니다. |
| **기반을 읽는 에이전트.** Claude Desktop, Cursor 또는 자체 에이전트를 쓰는 엔지니어링·운영 팀. | 기존 기반. 에이전트는 해당 기반으로 범위가 제한된 토큰을 사용해 MCP로 연결합니다. | *특정 날짜 기준 이 엔티티에 대한 사실, 두 대상 사이의 경로, 지난주에 바뀐 것.* 안정적인 식별자와 근거를 갖춘 구조화된 답. 에이전트가 기록하려는 것은 먼저 사람에게 갑니다. | 읽기 결과는 텍스트 구절이 아니라 타입과 날짜가 있는 데이터이며, 쓰기는 제안입니다. [MCP 가이드](web/src/docs/mcp.md)에 도구 목록이 있습니다. |
| **시스템의 관측 데이터.** 로보틱스, 모니터링, 보안 도구처럼 무엇을 언제 봤는지 이미 아는 시스템. | 관측 하나당 한 번의 푸시. 추출 계약(extraction contract) 형식 그대로, 관측 시각과 함께 보냅니다. rc7에서 새로 추가. | *이 객체는 08:05에 어디에 있었고, 지금은 어디에 있나?* 그 순간 유효했던 값과 그 근거가 된 관측. | 시스템과 그래프 사이에 모델이 없습니다. 함수형(functional) 속성은 이후 관측이 들어오면 이전 값을 종료시킵니다. [워크스루](docs/walkthrough.md)에서 `curl`로 처음부터 끝까지 실행해 볼 수 있습니다. |

워크스루는 전체 흐름을 가장 빠르게 살펴보는 방법입니다. 샘플 데이터, 수집, 질문, 근거가 포함된 답, 그리고 이 기반이 하지 않는 일까지 다룹니다.

## 기능

Rust 바이너리 하나와 Postgres 하나. 전문 검색은 바이너리에 내장되어 있고, 벡터는 pgvector에, 작업 큐는 테이블에 들어갑니다. 그 외에 따로 띄울 것은 없습니다.

| | |
|---|---|
| **완결된 애플리케이션** | 시스템 콘솔, 그래프 브라우저, 온톨로지 워크벤치를 하나의 웹 UI에 담았습니다. 라이브러리가 아닌 제품입니다. 설치하면 바로 동작합니다. |
| **지식 수집** | PDF, DOCX, PPTX, XLSX, XLS, ODS, CSV, TSV, Markdown, HTML, 일반 텍스트를 업로드할 수 있으며, 레거시 인코딩은 들어올 때 자동으로 감지합니다. 스캔본과 이미지는 MinerU 서비스나 Volcengine Ark 비전 모델이, 녹음은 화자를 구분하는 전사 모델이 읽습니다. 웹 페이지, RSS, GitHub, Jira, Notion, WebDAV, S3 호환 버킷은 일정에 따라 동기화되며, 그 밖의 모든 것은 API로 들어옵니다. |
| **검색과 채팅** | Tantivy 기반 전문 검색과 pgvector 기반 벡터 검색을 RRF로 결합합니다. 답변은 인라인 인용과 함께 스트리밍되며, 인용을 누르면 원문 구절이 열립니다. OpenAI 호환 엔드포인트(DeepSeek, Qwen, GLM, Ollama, vLLM)라면 무엇이든 쓸 수 있어 시스템 전체를 망 분리 환경에서 운영할 수 있습니다. |
| **에이전트 하네스와 에이전틱 RAG** | 시스템 전체를 대화로 조작할 수 있습니다. 내장 에이전트는 문서를 검색하고, 그래프를 탐색하며(임의 날짜 기준의 엔티티 사실, 또는 특정 기간에 바뀐 것), 마운트된 데이터베이스에 질의합니다. 같은 읽기 전용 도구가 MCP로도 노출됩니다. |
| **MCP를 통한 에이전트 연동** | 지식 기반마다 MCP 서버가 있어 Claude Desktop, Cursor, Workbuddy 등 다양한 에이전트 프레임워크가 세분화된 권한으로 연결할 수 있습니다. |
| **온톨로지와 콜드 스타트** | 새 지식 기반에는 고유한 어휘가 없으며, 생성 시 고른 팩에서 출발합니다. schema.org, W3C Org, PROV-O, FOAF, IOF Core 다섯 개가 바이너리에 포함되어 있습니다([내 산업용 팩 요청하기](https://github.com/deeplethe/utopia/issues/new?labels=enhancement&title=Ontology%20pack%20request)). 팩에 없는 용어는 등장할 때마다 집계되며, 자주 쓰이는 용어를 확인하면 온톨로지에 편입됩니다. |
| **이중 시간 그래프** | 추출 과정은 편집 가능한 온톨로지에 따라 문서를 엔티티와 사실로 변환합니다. 모든 사실은 언제 유효했는지와 어디에서 왔는지를 함께 가집니다. 사실을 정정하면 덮어쓰는 대신 이전 버전을 종료하고 새 버전을 그것과 연결하므로, 그래프는 두 개의 타임라인을 유지합니다. 세상에서 어떤 것이 사실이었던 시점, 그리고 시스템이 그것을 믿게 된 시점입니다. 엣지는 실체화(reified)되어 있어 엣지 자체도 속성을 가질 수 있습니다. |
| **엔티티 해소와 검토** | 중복은 세 단계로 해소합니다. 이름·별칭 정확 일치, 임베딩 유사도, 그리고 애매한 쌍에 대한 모델 판단입니다. 모든 병합은 되돌릴 수 있습니다. 불확실한 경우(낮은 신뢰도의 추출, 중복 의심, 카디널리티 충돌)는 검토 큐로 갑니다. |
| **에이전트 판정** | 에이전트는 상식과 업무 문서를 근거로 스스로 판정합니다. 신뢰도가 낮은 판정은 사람의 검토 큐로 가고, 그곳에서 사람이 내린 결정은 기록되어 에이전트 튜닝에 쓰이며 루프가 닫힙니다. |
| **추론과 도출** | 온톨로지 공리는 규칙으로 컴파일됩니다. 추이성, 대칭성, 역관계, 관계 계층이 전방 연쇄(forward chaining)로 새로운 사실을 도출합니다. 잘못된 공리는 잘못된 사실을 도출하므로 도출 기능은 기본적으로 꺼져 있습니다. 도출된 사실은 그래프에 그렇게 표시되고, 다른 사실과 마찬가지로 유효 기간과 신뢰도를 가지며, 무엇으로부터 도출되었는지 보여 줍니다. 단언된(asserted) 사실과 모순될 경우 단언된 사실이 우선합니다. |
| **충돌 탐지** | 세 종류의 충돌, 세 가지 선택지. 새 사실이 기존 사실과 충돌하면: 기존 사실 종료, 둘 다 유지, 또는 새 사실 거부. 데이터가 공리를 위반하면(자기 루프, 비대칭성, 추이적 순환, 카디널리티): 사실 철회, 공리 완화, 또는 둘 다 수용. 자기모순적인 온톨로지에서 나온 위반은 노이즈이므로 온톨로지 자체를 먼저 검사합니다. |
| **온톨로지 기반 질의** | 기반에 데이터베이스(Postgres, MySQL 및 그 프로토콜을 쓰는 엔진, ClickHouse, Iceberg / Delta Lake / Hive용 Trino, Databricks, Snowflake)를 마운트하면 채팅에서 문서와 함께 질의할 수 있습니다. 에이전트가 테이블을 온톨로지에 어떻게 매핑할지 제안하고, 사용자가 확인합니다. 그 바탕이 되는 방법론인 [Ontology2SQL](https://github.com/deeplethe/ontology2sql)은 SQLite와 PostgreSQL 기준 BIRD Mini-Dev에서 최고 수준(SOTA)의 성능을 기록했습니다([제출 내역](https://github.com/bird-bench/bird-bench.github.io/pull/218)). |
| **다중 사용자와 권한** | 지식 기반마다 고유한 멤버와 역할(소유자, 관리자, 편집자, 뷰어)이 있습니다. 공개 기반은 배포 내 모든 사용자가 읽을 수 있고, 제한된 기반은 초대받은 사람만 읽을 수 있습니다. 처음 등록한 계정이 시스템 관리자가 됩니다. |
| **의사결정 원장** | 사실의 확인·거부, 엔티티의 병합·되돌리기, 그래프 재구축 등 모든 작업은 누가, 언제, 그 시점에 대상이 어떤 모습이었는지를 기록으로 남깁니다. 원장은 추가 전용(append-only)이며, 기록은 그 대상이 사라진 뒤에도, 심지어 대상이 속했던 기반이 사라진 뒤에도 남습니다. |
| **[의사결정 인텔리전스 (개발 중)](#로드맵)** | 결정을 기록하고, 당시의 이해와 결정이 거쳐 간 과정을 모두 재현하며, 겹쳐 놓은 시나리오 위에서 추론합니다. |

## 빠른 시작

요구 사항: Docker (로컬 개발에는 Rust 1.85+, Node 20+, pnpm도 필요합니다).

사전 빌드 이미지는 `linux/amd64`와 `linux/arm64`용으로 배포되므로 x86-64 호스트는 물론 Apple Silicon과 AWS Graviton에서도 네이티브로 실행됩니다. `0.1.0-rc7`까지의 태그는 amd64 전용입니다.

사전 빌드 이미지로 시작하기:

```bash
git clone https://github.com/deeplethe/utopia.git
cd utopia
docker compose --profile app up -d
```

폐쇄망(인터넷이 차단된 환경)에 설치하려면 [airgap/README.md](airgap/README.md)를 참고하세요. 인터넷 PC에서 번들을 만들어 반입하고 `install.sh` 한 번으로 설치·업그레이드합니다.

http://localhost:1516 에 접속해 회원가입하세요. 첫 번째 계정은 자동으로 관리자가 되며, 동시에 모든 사용자가 읽을 수 있는 공개 지식 기반이 생성됩니다. 업무 문서를 추출하기 전에 관리 → 모델에서 모델 엔드포인트(채팅 및 임베딩)를 설정하세요.

데이터베이스 비밀번호(`.env`의 `UTOPIA_DB_PASSWORD`, 기본값 `utopia`)는 데이터 볼륨이 처음 초기화될 때 적용됩니다. 실행 중인 배포에서 비밀번호를 바꾸려면 데이터베이스에서도 변경하거나 — `docker compose exec db psql -U utopia -c "ALTER USER utopia PASSWORD '<new password>'"` — `docker compose --profile app down -v`로 처음부터 다시 시작하세요. 후자는 모든 데이터를 삭제합니다.

또는 소스에서 빌드하기:

```bash
docker compose -f docker-compose.yml -f docker-compose.build.yml --profile app up -d --build
```

### 로컬 개발

```bash
# 1. pgvector가 포함된 Postgres
docker compose up -d db

# 2. :1516 포트의 백엔드, 시작 시 마이그레이션 실행
cargo run -p utopia-server

# 3. :5173 포트의 프론트엔드, /api 요청을 백엔드로 프록시
cd web && pnpm install && pnpm dev
```

## 로드맵

- [ ] **의사결정 추론**: 제약 계산, 그리고 사후에 결정을 재현하기
- [ ] **비즈니스 규칙**: 엔티티의 속성 사실에 대해 사람이 작성하는 규칙(임계값 또는 범주 집합)으로 엔티티를 분류하고, 그 결과를 규칙과 전제를 설명으로 갖는 도출된 사실로 기록 ([#277](https://github.com/deeplethe/utopia/issues/277))
- [ ] **실행 게이트**: 에이전트의 호출을 온톨로지 규칙과 기호 논리로 검증
- [ ] **MaxCompute**: Alibaba Cloud MaxCompute에 대한 매핑 탐색과 Ontology2SQL (Trino를 통한 Iceberg / Delta Lake, Databricks, Snowflake는 반영 완료, 실제 클러스터 검증 대기 중)
- [ ] **더 많은 소스**: Feishu 커넥터
- [ ] **MCP를 통한 에이전트 메모리**: 에피소드 쓰기, retrieve 엔드포인트, MCP 서버
- [ ] **엔터프라이즈**: OIDC SSO, 백업 및 복원 명령, 10만 문서 규모 벤치마크

## 상태

Utopia는 아직 **v0.1** 단계입니다. 데이터베이스 스키마는 버전마다 바뀌며, 마이그레이션은 앞으로만 진행되고 롤백은 지원하지 않습니다. 운영 환경에서는 `UTOPIA_IMAGE`로 특정 버전을 고정하고, 업그레이드 전에 데이터베이스와 `data` 디렉터리를 함께 백업하세요.

공용 인터넷에 노출하기 전에 [SECURITY.md](SECURITY.md)를 꼭 읽어 주세요.

## Star History

<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/deeplethe/utopia/assets/assets/star-history.svg">
  <img src="https://raw.githubusercontent.com/deeplethe/utopia/assets/assets/star-history-light.svg" alt="Star History" width="820">
</picture>

</div>

## 커뮤니티

- 💬 [Discussions](https://github.com/deeplethe/utopia/discussions): 프로젝트에 대해 토론하고, 경험을 공유하고, 피드백을 남겨 주세요
- 🐛 [Issues](https://github.com/deeplethe/utopia/issues): 버그 제보, 설계 관련 질문, 기능 요청
- 🤝 [기여하기](CONTRIBUTING.md): 개발 환경 설정, 푸시 전 점검, DCO 서명
- 🔌 [Ontology2SQL](https://github.com/deeplethe/ontology2sql): 위에서 언급한 온톨로지 기반 text-to-SQL 방법론

## 라이선스

[Apache-2.0](LICENSE)
