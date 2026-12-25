---
title: "AI 기능"
description: "GitComet Pro의 선택적 AI 기능을 켜고, 로컬 모델, API 엔드포인트, 코딩 에이전트 CLI 가운데 제공업체를 고른 뒤, AI 커밋 메시지, 설명, AI 메모, AI 리뷰 보고서, 병합 충돌 도움, 코딩 에이전트 세션 상태를 사용합니다."
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 7
reviewedVersion: "1.1.0"
origin: ai
---

GitComet Pro의 AI 기능은 선택 사항이며 **기본적으로 꺼져 있습니다**. 직접 켜고 제공업체를 설정하기 전에는 AI와 관련된 어떤 것도 실행되지 않고 어디로도 전송되지 않습니다. AI 요청을 보내는 모든 작업에는 AI 표시가 있어 앱의 다른 부분과 구별할 수 있습니다.

## AI를 켜고 제공업체 선택하기

1. Global Settings(macOS에서는 `Cmd+,`, Windows와 Linux에서는 `Ctrl+,`)를 열고 **AI Providers**를 선택하십시오.
2. **AI features**를 켜십시오.
3. 제공업체 타일을 선택하고 설정을 채운 다음 **Save**를 선택하십시오. **Test connection**은 제공업체에 짧은 테스트 요청을 보냅니다.

| 제공업체 | 사용하는 것 |
| --- | --- |
| **Local model** | 이 컴퓨터에 있는 모델 서버. 요청은 이 컴퓨터를 벗어나지 않습니다. |
| **OpenAI compatible** | OpenAI 형식을 지원하는 모든 API. **Endpoint**(기본 URL. 필요하면 `/v1` 포함), **Model name**, **API key**를 입력합니다. |
| **Anthropic Messages** | Anthropic의 Messages API. 자신의 API 키를 사용합니다. |
| **Claude Code CLI**, **Codex CLI**, **OpenCode CLI**, **GitHub Copilot CLI** | 이 컴퓨터에 설치된 코딩 에이전트 CLI. 자신의 로그인으로 사용합니다. GitComet Pro는 `PATH`에서 CLI를 찾습니다. 다른 것을 사용하려면 **Binary path**를 입력하십시오. |

제공업체마다 스위치가 있습니다. 여러 개가 켜져 있으면 요청은 **Default**로 표시된 제공업체로 갑니다. 이를 바꾸려면 **Make default**를 선택하십시오. 페이지 위쪽의 **Network** 줄은 **Requests stay on this machine**이나 호스트 이름이 붙은 **Requests go to**처럼 요청이 어디로 가는지 항상 알려 줍니다.

API 키는 GitComet Pro의 설정 파일이 아니라 운영 체제의 키체인에 보관됩니다. **Remove**는 제공업체와 저장된 키를 삭제합니다.

**AI features**를 끄면 모든 AI 경로가 한꺼번에 멈추고 AI 보기가 비워집니다.

### Windows의 CLI 제공업체

Windows에서는 npm으로 설치한 CLI가 `.cmd` 파일로 시작됩니다. GitComet Pro가 CLI를 시작하지 못하면 그 `.exe` 또는 `.cmd` 파일의 경로를 **Binary path**에 입력하십시오.

## AI 커밋 메시지

스테이징한 변경 사항이 있을 때 커밋 상자의 **Previous commit messages** 옆에 있는 AI 버튼을 선택하십시오. GitComet Pro가 스테이징한 변경 사항에 대한 메시지를 작성해 커밋 상자에 넣으며, 커밋하기 전에 편집할 수 있습니다.

## 변경 사항 설명 보기

History에서 파일의 변경 사항을 연 다음 명령 팔레트에서 **Explain this change**를 실행하거나, macOS에서는 `Cmd+Option+E`, Windows와 Linux에서는 `Ctrl+Alt+E`를 누르십시오. 설명은 사이드바의 **AI** 탭에 나타납니다.

**Annotate this change**는 선택한 커밋이나 작업 폴더 변경 사항의 각 부분에 대해 짧은 메모와 위험 수준을 요청합니다. 메모를 선택하면 해당 파일이 diff에서 열립니다. 메모는 모델이 변경 사항을 읽은 결과이며 판정이 아닙니다.

## AI로 병합 충돌 해결하기

병합이 충돌로 멈추면 History의 **Abort merge** 옆에 **Resolve using AI**가 표시됩니다. CLI 제공업체 중 하나가 필요하며, 모델 엔드포인트만으로는 파일을 편집할 수 없습니다.

1. 먼저 GitComet이 안전하게 해결할 수 있는 부분을 해결하고, 완전히 해결한 파일을 스테이징합니다.
2. 그런 다음 GitComet Pro가 작업 폴더에서 CLI를 에이전트로 시작하고, 남은 충돌과 두 브랜치의 요약, 사용자가 추가한 지침을 전달합니다.
3. 열리는 패널에서 대화를 따라가십시오. 실행하는 동안 모델, 추론 수준, 접근 수준을 바꿀 수 있습니다.

| 접근 수준 | 에이전트가 할 수 있는 일 |
| --- | --- |
| **Sandboxed** | 파일 편집과 명령 실행. 히스토리를 바꾸는 Git 명령은 GitComet Pro가 거부합니다. |
| **Ask first** | 모든 명령과 편집이 사용자의 승인을 기다립니다. |
| **Full access**(기본값) | CLI 자체가 허용하는 모든 것. GitComet Pro는 히스토리를 보호하지 않습니다. |

GitComet Pro는 에이전트가 해결한 파일을 스테이징하지만 커밋하지는 않습니다. 일부 파일은 에이전트에 전달하지 않고 이유와 함께 이름을 표시합니다. 한쪽에서만 삭제, 추가, 이름 변경된 파일, 하위 모듈, 심볼릭 링크, Git LFS 파일, `.gitattributes`가 다른 방식으로 병합하도록 지정한 파일, UTF-8이 아닌 텍스트, 병합이 멈춘 뒤 디스크에서 바뀐 파일 등이 여기에 해당합니다.

**Stop and close**는 세션을 끝냅니다. 패널을 최소화해도 에이전트는 계속 작업합니다. 저장소 탭에는 작업 중, 확인 필요, 완료, 실패 가운데 세션의 상태를 나타내는 표시가 있습니다. 에이전트가 작업하는 동안 앱을 종료하거나 창이나 탭을 닫으려고 하면 먼저 확인을 요청합니다.

## AI 리뷰 보고서

[Review](../review/)에서 풀 리퀘스트를 열면 **Report** 탭에 AI 보고서가 있습니다. 선택한 코딩 에이전트 CLI가 각각 풀 리퀘스트를 리뷰하고, 관리자 모델이 그 답변을 모아 코드 줄에 연결된 발견 사항으로 정리합니다. 보고서는 발견 사항만 제시하고 판정은 내리지 않으며, 호스팅 서비스에 아무것도 게시하지 않습니다.

### 리뷰 설정과 실행

1. **Report** 탭을 여십시오. **Reviewers** 아래에서 리뷰할 CLI를 선택하고 **Manager**를 선택하십시오. Codex, Claude Code, GitHub Copilot, OpenCode 1이 리뷰할 수 있습니다. 모델 엔드포인트는 관리자가 될 수는 있지만 리뷰어가 될 수는 없습니다.
2. 이번 실행의 **Permissions**를 선택하십시오. 하나의 수준이 모든 리뷰어에게 적용됩니다.
3. **Instructions** 아래에서 리뷰어가 따라야 할 지침을 선택하십시오.
4. 실행 버튼 위에 표시된 worktree를 확인한 다음 **Run review**를 선택하십시오. **Full permissions**에서는 버튼이 **Run · Full access**로 표시됩니다.

각 리뷰어는 풀 리퀘스트의 최신 커밋을 담은 하나의 worktree에서 따로 리뷰를 진행합니다. 변경 사항이 없는 worktree가 없으면 GitComet Pro가 실행을 위해 worktree를 추가하고, 끝난 뒤에도 남겨 둡니다.

| 권한 | 리뷰어가 할 수 있는 일 |
| --- | --- |
| **Read only** | 저장소의 파일을 읽고 인식된 검사용 명령을 실행합니다. GitComet Pro는 편집을 거부하고 그 밖의 작업은 모두 물어봅니다. |
| **Auto** | 저장소 밖의 파일도 묻지 않고 읽습니다. 이 경우 비공개 파일이 노출될 수 있습니다. |
| **Full permissions** | 묻지 않고 worktree 밖의 파일을 읽고 편집하고, 명령을 실행하고, 커밋을 푸시합니다. 신뢰하는 변경 사항에만 사용하십시오. |

기본값은 **Full permissions**입니다. Global Settings → **Code Review** → **AI report**에서 **Default permissions**, 기본 리뷰어, 관리자를 설정하십시오. Report 탭에서 선택한 내용은 한 번의 실행에만 적용됩니다.

지침을 작성하려면 Global Settings → **Code Review** → **Instructions**를 열고 **Add instruction**을 선택하십시오. 이름과 리뷰어가 읽을 텍스트를 입력하십시오. **Include by default**를 켜면 새로 실행할 때마다 선택됩니다. 지침은 이 기기에 일반 텍스트로 저장되므로 비밀 정보는 넣지 마십시오.

풀 리퀘스트가 `.claude`나 `.codex` 아래의 파일처럼 코딩 에이전트의 설정을 바꾸면, **Review with these files in effect**를 선택할 때까지 실행이 대기합니다.

### 리뷰가 실행되는 동안

리뷰어마다 대화가 따로 있어 질문과 승인 요청에 답하거나 **Stop**으로 멈출 수 있습니다. **Finish with N reviews**는 남은 리뷰어를 멈추고, 완료된 리뷰 N개를 관리자에게 전달합니다. **Cancel review**는 보고서 없이 실행을 끝냅니다.

리뷰가 실행되는 동안에도 계속 작업할 수 있습니다. Explore의 풀 리퀘스트 미리 보기와 사이드바의 **Coding agents** 섹션에 상태가 표시됩니다. 실행 중에 앱을 종료할 때 **Save and quit**를 선택하면 완료된 답변이 이 기기에 보관되어 나중에 Report 탭에서 **Resume review**를 선택할 수 있고, **Discard and quit**를 선택하면 끝나지 않은 실행을 버립니다.

### 보고서 읽기

보고서 맨 위의 **Where to look**에는 변경된 파일과 함께, 각 파일을 언급한 발견 사항 수, 최근 그 파일을 바꾼 커밋 수, 변경된 함수의 복잡도가 어떻게 달라졌는지가 표시됩니다. 이어서 발견 사항이 나오며, 각각 심각도와 이를 제기한 리뷰어 수가 붙어 있습니다.

- **Show in code**는 발견 사항이 가리키는 줄을 열고, 뒤로를 누르면 보고서로 돌아갑니다.
- **Comment**는 발견 사항의 텍스트가 채워진 Review의 의견 작성기를 열어, 편집한 뒤 게시할 수 있게 합니다.
- **Dismiss**는 발견 사항을 접고, **Undo**는 되돌립니다. **Copy findings**는 닫지 않은 발견 사항을 복사합니다.
- **Reviewer results**는 각 리뷰어의 답변을 보여 줍니다.

풀 리퀘스트에 새 커밋이 있으면 보고서에 어느 리비전을 대상으로 만들어졌는지 표시됩니다. 발견 사항은 해당 줄을 따라가며, 줄이 사라진 발견 사항은 파일 의견으로 게시할 수 있습니다. **Review again**은 새로 실행을 시작합니다.

관리자가 요약을 주지 않으면 **Summarise again**이 같은 리뷰로 한 번 더 요청합니다. 풀 리퀘스트가 바뀐 뒤에는 제공되지 않습니다.

## 코딩 에이전트 세션

GitComet Pro는 사용자가 전용 앱이나 터미널에서 직접 실행하는 코딩 에이전트가 저장소에서 작업하는 동안 이를 보여 줍니다. 대상은 Claude Code, Codex, OpenCode, GitHub Copilot CLI입니다. GitComet Pro가 에이전트를 시작하거나 조종하지는 않습니다.

AI와 해당 에이전트의 CLI 제공업체를 켜면 다음과 같이 동작합니다.

- History는 활성 세션마다 작업의 기준이 되는 커밋을 표시하고, 실행 중, 응답 대기, 유휴 상태에 따라 색을 다르게 합니다.
- 사이드바의 **Coding agents** 섹션과 상태 항목에 세션이 나열됩니다.
- 세션 메뉴에서는 창을 앞으로 가져오거나 에이전트 앱에서 열고, 터미널에서 이어서 진행하고, 재개 명령이나 세션 ID를 복사하고, worktree를 열 수 있습니다.

### 세션 상태 훅

훅이 없으면 GitComet Pro는 각 에이전트가 남긴 기록에서 상태를 읽습니다. Claude Code와 Codex에는 세션이 사용자를 기다릴 때 알려 주는 훅도 설치할 수 있습니다. Global Settings → **AI Providers**에서 에이전트를 선택하고 **Install hooks**를 선택하십시오. GitComet Pro는 먼저 에이전트의 설정 파일을 `*.before-gitcomet-pro`로 복사해 둔 다음 그 파일에 훅을 씁니다.

- Claude Code: `~/.claude/settings.json`(또는 `CLAUDE_CONFIG_DIR`의 폴더)
- Codex: `~/.codex/hooks.json`(또는 `CODEX_HOME`의 폴더). Codex는 새 훅을 실행하기 전에 `/hooks`에서 신뢰하도록 요청합니다.

각 훅은 GitComet Pro 자체 명령을 실행하며, 이 명령은 세션의 ID, 폴더, 상태만 기록하고 프롬프트는 기록하지 않습니다. **Uninstall hooks**로 제거합니다. 앱을 옮겼다면 훅을 다시 설치하십시오.

### GNOME의 터미널 창

GNOME에서는 GNOME Shell만 다른 앱의 창을 앞으로 가져올 수 있습니다. 에이전트를 클릭했을 때 에이전트가 실행되는 터미널 창이 앞으로 나오게 하려면 **AI Providers**에서 **Install GNOME extension**을 선택하십시오. 이 확장 프로그램은 창 목록을 확인하고 GitComet Pro가 요청한 창을 앞으로 가져올 뿐 다른 일은 하지 않습니다. GNOME은 로그아웃했다가 다시 로그인한 뒤에 새 확장 프로그램을 시작합니다.

## 개인정보 보호

- **요청은 선택한 제공업체로 바로 갑니다.** GitComet Pro 서버를 거치지 않습니다. 로컬 모델을 사용하면 요청이 컴퓨터를 벗어나지 않습니다.
- **에이전트 세션에서는 메타데이터만 읽습니다.** GitComet Pro는 에이전트가 디스크에 남긴 내용에서 세션 ID, 폴더, 상태, 시간, 세션 제목을 읽으며 프롬프트나 메시지는 읽지 않습니다. 훅을 설치하지 않는 한 에이전트의 설정에 아무것도 쓰지 않습니다.

CLI 제공업체가 할 수 있는 일은 기능에 따라 다릅니다.

| 기능 | CLI가 실행되는 위치와 제한 |
| --- | --- |
| 커밋 메시지, 설명, 메모 | 빈 폴더에서 요청마다 한 번씩, 도구를 끄고 실행하며 아무것도 남기지 않습니다. |
| Resolve using AI | 작업 폴더. 접근 수준이 제한을 정합니다. **Full access**는 제한을 CLI에 맡깁니다. |
| AI 리뷰 보고서 | 풀 리퀘스트의 저장소. **Auto**는 그 밖의 파일도 읽습니다. 기본값인 **Full permissions**는 그 파일을 편집하기도 합니다. |

CLI는 사용자의 로그인과 자체 제공업체를 사용합니다.

### AI 보고서가 전송하고 보관하는 내용

리뷰어 CLI는 각각 풀 리퀘스트의 저장소를 직접 읽습니다. **GitComet's notes** 아래에서 리뷰어에게 함께 줄 메모를 선택하십시오. 어떤 메모가 처음부터 선택되어 있을지는 Global Settings → **Code Review**에서 설정합니다.

메모에는 풀 리퀘스트의 제목과 설명, 커밋 제목, 검사, 변경된 파일의 경로와 줄 수가 들어 있습니다. 복잡도, 히스토리, 코드 소유자처럼 GitComet이 직접 측정한 값도 포함됩니다. 소스 코드 텍스트는 들어 있지 않습니다.

리뷰어는 선택한 각 지침의 텍스트도 받습니다.

관리자는 리뷰어의 답변과 변경된 파일의 경로를 받습니다.

보고서와 리뷰어의 답변은 이 기기에 저장됩니다. 로그아웃하거나, 호스팅 서비스 연결을 제거하거나, 저장소 승인을 취소하면 삭제됩니다.
