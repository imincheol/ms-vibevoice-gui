# VibeVoice 로컬 실행 프로젝트 (Local Wrapper KOR)

이 프로젝트는 [Microsoft VibeVoice](https://github.com/microsoft/VibeVoice)를 로컬 환경(Mac/Linux)에서 안정적으로 실행하고, 한국어 사용자에게 최적화된 경험을 제공하기 위해 수정된 **커스텀 래퍼(Wrapper)** 저장소입니다.

> **💡 참고**: 이 저장소는 원본 VibeVoice 코드를 포함하고 있으나, 편의성을 위해 **Git 히스토리가 분리**되어 있습니다 (`VibeVoice/.git` 제거됨).

## 🛠️ 주요 변경 사항 (Modifications)

원본 프로젝트 대비 다음과 같은 사항이 개선/수정되었습니다.

### 1. 한글화 (Localization)
- **웹 인터페이스 전면 한글화**: `VibeVoice/demo/web/index.html` 수정을 통해 모든 UI 요소(버튼, 라벨, 로그 메시지)를 한국어로 번역했습니다.
- **국가별 필터링 기능 추가**: 언어 선택 드롭다운을 통해 원하는 언어의 목소리만 필터링해서 볼 수 있습니다.

### 2. 기능 추가
- **일괄 다운로드(Batch Download)**: 스트리밍이 아닌 전체 오디오를 한 번에 생성하고 다운로드하는 기능을 추가했습니다 (`/generate` 엔드포인트 구현).

### 3. 편의성 증대
- **간편 실행 스크립트**: 복잡한 명령어를 칠 필요 없이 `run_all.sh` 하나로 실행 가능합니다.
- **의존성 자동 관리**: `setup_env.sh`를 통해 실행에 필요한 Python 패키지를 자동으로 설치합니다.

---

## 📌 향후 업데이트 가이드

이 저장소는 원본 VibeVoice 리포지토리와 연결이 끊겨 있습니다(Detached).
만약 원본 VibeVoice가 업데이트되어 이를 반영하고 싶다면, 다음 절차를 권장합니다:

1. `VibeVoice` 폴더 내용을 백업하거나 삭제합니다.
2. 최신 VibeVoice를 다시 클론합니다: `git clone https://github.com/microsoft/VibeVoice`
3. 이 저장소에 포함된 `run_*.sh` 스크립트는 그대로 사용 가능합니다.
4. **주의**: `demo/web/index.html` 등의 수정 사항이 덮어씌워지므로, 기존 파일 내용을 미리 백업해 두었다가 다시 적용해야 합니다.

---

## 📄 라이선스 (License)

이 프로젝트는 [Microsoft VibeVoice](https://github.com/microsoft/VibeVoice) (MIT License)를 기반으로 수정되었습니다.
This project is modifying Microsoft VibeVoice (MIT License).

원본 라이선스 전문은 `VibeVoice/LICENSE` 파일에서 확인하실 수 있습니다.

이 프로젝트를 처음 실행한다면 아래 단계를 순서대로 진행해 주세요.

### 1. 프로젝트 클론 (Clone)
```bash
git clone <YOUR_REPOSITORY_URL>
cd <REPOSITORY_NAME>
```

### 2. 가상환경 생성 및 패키지 설치
`setup_env.sh` 스크립트를 실행하면 Python 가상환경(`venv`)이 생성되고, 필요한 모든 라이브러리가 자동으로 설치됩니다.
```bash
chmod +x setup_env.sh
./setup_env.sh
```

### 3. 모델 파일 다운로드 (필수!)
Github 용량 제한으로 인해 **AI 모델 파일(Checkpoint)은 포함되어 있지 않습니다.**
아래 링크에서 모델을 다운로드하여 지정된 경로에 넣어주셔야 정상 작동합니다.

1.  **다운로드 링크**: [HuggingFace - Microsoft VibeVoice Checkpoints](https://huggingface.co/collections/microsoft/vibevoice-68a2ef24a875c44be47b034f)
2.  **파일 위치**: 다운로드한 파일들을 `VibeVoice/checkpoints/` 폴더 안에 넣어주세요.
    *   `VibeVoice/checkpoints/vibevoice_base.pt` (예시)
    *   폴더가 없다면 직접 생성해 주세요: `mkdir -p VibeVoice/checkpoints`

---

## 🚀 실행 가이드 (Usage)

### ✅ 통합 실행 (권장)
가장 쉬운 방법입니다. 로컬 서버 실행, 브라우저 열기, 외부 접속 터널링(Ngrok)을 한 번에 처리합니다.

```bash
chmod +x run_all.sh
./run_all.sh
```
터미널에 표시되는 `Ngrok URL`을 통해 외부에서도 접속할 수 있습니다.

### 🧩 개별 실행
필요에 따라 각 기능을 따로 실행할 수도 있습니다.

| 스크립트 | 명령어 | 용도 |
|---|---|---|
| **로컬 서버** | `./run_local.sh` | 로컬(`localhost:8000`)에서만 실행합니다. |
| **외부 접속** | `./run_ngrok.sh` | 이미 서버가 켜져 있을 때, Ngrok 터널만 따로 엽니다. |
| **환경 설정** | `./setup_env.sh` | 패키지를 재설치하거나 환경을 초기화할 때 사용합니다. |
| **디버깅** | `./debug_start.sh` | 실행 로그를 자세히 보며 오류를 찾을 때 사용합니다. |


| 스크립트 파일 | 역할 | 설명 |
|---|---|---|
| **`run_all.sh`** | **통합 실행 (추천)** | 전체 시스템을 한 번에 실행합니다. |
| `run_local.sh` | 로컬 서버 실행 | `localhost:8000`에 서버를 띄웁니다. (외부 접속 X) |
| `run_ngrok.sh` | Ngrok 실행 | 로컬 포트를 외부 URL로 연결합니다. |
| `setup_env.sh` | 환경 설정 | `venv` 생성 및 패키지 설치를 담당합니다. |
| `debug_start.sh` | 디버깅 | 문제 발생 시 상세 로그를 확인하며 실행합니다. |

---

## ⚠️ 문제 해결 (Troubleshooting)

**"Permission denied" 오류:**
스크립트 실행 권한을 부여하세요.
```bash
chmod +x *.sh
```

**"Address already in use" 오류:**
실행 중인 포트 충돌 시 프로세스를 종료하세요.
```bash
pkill -f "ngrok|uvicorn"
```

