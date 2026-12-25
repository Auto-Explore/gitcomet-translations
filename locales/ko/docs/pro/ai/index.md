---
title: "전송되는 내용과 AI 끄기"
navTitle: "AI"
description: "GitComet Pro의 AI 기능은 기본적으로 꺼져 있습니다. 사용할 수 있는 제공업체, 각 AI 작업이 전송하는 내용, AI를 완전히 끄는 방법을 알아봅니다."
section: pro-ai
sectionTitle: "AI"
sectionOrder: 105
order: 1
reviewedVersion: "1.1.0"
origin: ai
---

GitComet Pro는 AI 없이도 작동합니다. AI 기능은 켜기 전까지 꺼져 있으며, 직접 선택하고 비용을 지불하는 제공업체를 사용합니다. GitComet 서버는 코드나 요청을 받지 않습니다.

## AI 켜기와 끄기

Global Settings → **AI Providers**를 엽니다. **AI features** 스위치가 모든 AI 경로를 제어합니다. 꺼져 있는 동안에는 AI와 관련된 어떤 것도 실행되지 않고 AI 보기는 비어 있습니다.

스위치 아래의 **Network** 줄은 현재 요청이 어디로 가는지 쉬운 말로 알려 줍니다. 예를 들면 "AI features are off. Nothing is contacted." 또는 "Requests go to api.example.com."입니다.

## 제공업체

제공업체마다 타일과 스위치가 있습니다. 둘 이상 켜져 있으면 요청은 **Default**로 표시된 제공업체로 갑니다. 이를 바꾸려면 **Make default**를 선택합니다.

- **Local model**: Ollama, llama.cpp, LM Studio처럼 사용자 컴퓨터에서 실행되는 서버입니다. 요청은 이 컴퓨터를 벗어나지 않습니다.
- **OpenAI compatible**: OpenRouter처럼 OpenAI API를 지원하는 모든 엔드포인트를 자신의 키로 사용합니다.
- **Anthropic Messages**: Anthropic API를 자신의 키로 사용합니다.
- 설치하고 로그인해 둔 **Claude Code**, **Codex**, **OpenCode**, **GitHub Copilot** 명령줄 도구.

명령줄 도구는 사용자의 로그인으로 자체 제공업체에 요청을 보내므로 해당 제공업체의 약관이 적용됩니다. 커밋 메시지, 설명, 초안의 경우 요청마다 한 번씩, 이 기기의 빈 폴더에서, 도구를 끈 상태로 실행됩니다. **Resolve using AI**와 AI 리뷰 보고서는 선택한 접근 권한으로 저장소에서 에이전트로 실행합니다.

입력한 키는 운영 체제의 키체인에 보관됩니다.

## 각 AI 작업이 전송하는 내용

AI 요청을 보내는 모든 작업에는 AI 표시가 있습니다. 선택하기 전에 도구 설명에서 무엇을 묻는지, 무엇을 보내는지, 어떤 제공업체와 모델과 추론 수준이 답하는지 확인할 수 있습니다. 예를 들어 커밋 메시지 초안은 스테이징한 diff와 최근 커밋 제목을 보냅니다.

GitComet Pro의 AI 작업은 다음과 같습니다.

- **Write a commit message with AI**로 커밋 메시지 초안 작성
- History의 **AI** 탭에서 각 부분에 대한 메모와 **Explain this change**
- Review의 상황에 맞는 메뉴에서 클릭하거나 선택한 줄에 대한 **Explain**
- Review의 **Context** 탭에서 변경 사항 전체의 요약 초안
- Explore에서 풀 리퀘스트 제목과 설명 초안 작성
- 풀 리퀘스트에 대한 [AI 리뷰 보고서](/gitcomet-pro/ai-features/#ai-review-reports). 선택한 코딩 에이전트가 리뷰하고, 관리자 모델이 그 답을 모아 발견 사항으로 정리합니다.
- **Resolve using AI**. 병합에 GitComet이 스스로 해결할 수 없는 충돌이 있는 동안 **Abort merge** 옆에 표시됩니다. 코딩 에이전트를 지켜볼 수 있는 세션으로 실행하며, 커밋은 하지 않습니다.

백그라운드에서 전송되는 것은 없습니다. 표시가 있는 작업을 선택할 때만 요청이 시작됩니다.
