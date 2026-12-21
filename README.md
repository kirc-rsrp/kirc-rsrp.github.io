# 「종교와 세속」 연구단 웹진 (한·영)

Quarto로 만들고 GitHub Pages에 무료로 게시하는 웹진입니다.
한국어판은 사이트 첫 화면(`/`)에, 영어판은 `/en/`에 게시되며,
메뉴의 **English / 한국어** 버튼을 누르면 같은 페이지의 다른 언어판으로 이동합니다.

---

## 1. 폴더 구조

```
webzine/
├─ ko/                     ← 한국어판
│  ├─ _quarto.yml          ← 사이트 제목·메뉴·하단 문구 설정
│  ├─ index.qmd            ← 첫 화면 (최근 글 + 연구단 소식 자동 목록)
│  ├─ issues.qmd           ← 웹진 호별 목록 (자동)
│  ├─ progress.qmd         ← 연구 진행상황 목록 (자동)
│  ├─ about.qmd            ← 연구단 소개
│  ├─ members.qmd          ← 구성원
│  ├─ issues/
│  │  ├─ _metadata.yml     ← 모든 글 공통 설정 (인용 정보, 목차)
│  │  └─ 2026-vol01/       ← 한 호 = 폴더 하나
│  │     ├─ index.qmd      ← 호 표지
│  │     ├─ cover.png      ← 표지 이미지
│  │     ├─ 01-editorial.qmd
│  │     └─ 02-field-report.qmd   ← 사진·유튜브 넣는 예시
│  ├─ progress/            ← 소식 하나 = 파일 하나
│  └─ images/              ← 공용 이미지, 구성원 사진(images/members/)
├─ en/                     ← 영어판 (구조 동일)
├─ shared/
│  ├─ custom.scss          ← 색·글꼴 (두 언어판 공통)
│  └─ lang-switch.html     ← 언어 전환 스크립트
├─ .github/workflows/publish.yml  ← 자동 게시 설정
└─ build.sh                ← 내 컴퓨터에서 미리보기
```

**영어판과 한국어판은 파일 경로를 똑같이 맞춰야** 언어 전환 버튼이 같은 글로 연결됩니다.
(예: `ko/issues/2026-vol01/01-editorial.qmd` ↔ `en/issues/2026-vol01/01-editorial.qmd`)
대응하는 영어 글이 아직 없으면 버튼은 영어판 첫 화면으로 이동합니다.

---

## 2. 처음 게시하기 (한 번만)

### ① GitHub 가입과 연구단 조직 만들기
1. <https://github.com/signup> 에서 개인 계정을 만듭니다 (무료).
2. 오른쪽 위 프로필 → **Your organizations** → **New organization** → **Free** 플랜으로
   연구단 조직 계정을 만듭니다. 연락 이메일은 연구단 공용 메일을 쓰고,
   관리자(Owner)를 두 명 이상 지정해 둡니다.

### ② 저장소 만들기
- 조직 안에서 **New repository** → 이름을 **`kirc-rsrp.github.io`** 로 정하고 **Public**으로 만듭니다.
  - 이렇게 하면 웹진 주소가 `https://kirc-rsrp.github.io/` 가 됩니다.
  - 다른 이름(예: `webzine`)을 쓰면 주소가 `https://kirc-rsrp.github.io/webzine/` 이 됩니다.
- 무료 계정에서는 저장소가 **공개**여야 하므로, 공개 전 원고나 개인 정보는 올리지 마세요.

### ③ 파일 올리기
- 명령어가 익숙하지 않다면 **GitHub Desktop**(<https://desktop.github.com>)을 설치해
  저장소를 내 컴퓨터로 내려받은 뒤, 이 폴더의 내용을 그 안에 복사하고 **Commit → Push** 합니다.
- `.github` 폴더처럼 점으로 시작하는 폴더도 빠짐없이 올라가야 합니다.

### ④ 자동 게시 켜기
- 저장소 **Settings → Pages → Build and deployment → Source**를 **GitHub Actions**로 바꿉니다.
- 이후에는 파일을 올릴 때마다(Push) 몇 분 안에 사이트가 자동으로 갱신됩니다.
  진행 상황은 저장소의 **Actions** 탭에서 볼 수 있습니다.

### ⑤ 바꿔 넣어야 할 곳
| 파일 | 항목 |
|---|---|
| `ko/_quarto.yml`, `en/_quarto.yml` | `site-url` (게시된 주소), 유튜브 채널 주소, 메일리 구독 주소 |
| `ko/index.qmd` | 구독 버튼의 메일리 주소 |
| `ko/about.qmd`, `en/about.qmd` | 연구 목적·내용·연락처, 연구소 공식 영문 명칭 확인 |
| `ko/members.qmd`, `en/members.qmd` | 구성원 이름·직위·전공, 사진 |
| `*/images/favicon.png` | 브라우저 탭 아이콘 |

---

## 3. 평소 운영

### 새 호 내기
1. `ko/issues/` 안의 `2026-vol01` 폴더를 복사해 `2027-vol02` 처럼 이름을 바꿉니다.
2. `index.qmd`(호 표지)의 제목·날짜·설명을 고치고 `cover.png`를 바꿉니다.
3. 글 파일(`01-….qmd`, `02-….qmd`)을 고치거나 추가합니다. 머리말의 `order:` 숫자가 호 안의 순서입니다.
4. 영어판도 `en/issues/` 에 같은 이름으로 만듭니다(번역할 글만).
5. 올리면(Push) 첫 화면, 호별 목록, RSS가 모두 자동으로 갱신됩니다.

### 연구 진행상황 소식 올리기
- `ko/progress/` 에 `2027-03-10-seminar.qmd` 같은 파일을 하나 추가합니다. 예시 파일을 복사해 쓰면 됩니다.

### 사진
- 긴 변 1,600px 정도, 장당 300KB 안쪽(JPG 또는 WebP)으로 줄여서 올리세요.
  GitHub Pages는 사이트 전체가 1GB를 넘을 수 없습니다.
- 원본 고해상도 사진은 연구단 공용 드라이브에 따로 보관합니다.

### 유튜브 영상
```
{{< video https://www.youtube-nocookie.com/embed/VIDEO_ID title="영상 제목" >}}
```
- `VIDEO_ID`는 유튜브 주소 `watch?v=` 뒤의 문자열입니다.
- 유튜브에 올릴 때 **퍼가기 허용**이 켜져 있어야 재생됩니다.

### 인용 정보
- `issues/` 안의 모든 글 끝에는 BibTeX와 인용 형식이 자동으로 붙고,
  구글 학술검색용 메타데이터도 들어갑니다(`issues/_metadata.yml`에서 끌 수 있음).
- 한국어 필자 이름은 띄어 쓰지 않고(예: `홍길동`) 적어야 인용 정보에 그대로 표기됩니다.

---

## 4. 메일리 뉴스레터와 연결하기
1. 메일리(<https://maily.so>)에서 연구단 공용 메일로 가입하고 뉴스레터를 만듭니다.
2. 메일리 구독 페이지 주소를 `_quarto.yml`의 `구독하기` 메뉴와 `index.qmd`의 구독 버튼에 넣습니다.
3. 새 호가 게시되면 메일리에서 짧은 소개와 웹진 글 링크(유튜브 영상은 썸네일)를 담아 발송합니다.
   메일 안에서는 영상이 재생되지 않으므로, 영상은 웹진 페이지로 연결하는 것이 좋습니다.

---

## 5. 내 컴퓨터에서 미리 보기 (선택)
1. Quarto를 설치합니다: <https://quarto.org/docs/get-started/>
2. Mac/Linux: 이 폴더에서 `bash build.sh` → 브라우저에서 `http://localhost:8000`
3. Windows: 명령 프롬프트에서
   ```
   cd ko && quarto render && cd ..\en && quarto render && cd ..
   python -m http.server 8000 --directory _site
   ```
   ※ 반드시 **한국어판을 먼저** 렌더링하세요. 한국어판 렌더링이 `_site` 폴더를 새로 만들기 때문입니다.
- 한 언어판만 고칠 때는 `ko` 또는 `en` 폴더에서 `quarto preview` 를 써도 됩니다(언어 전환 버튼만 작동하지 않음).
