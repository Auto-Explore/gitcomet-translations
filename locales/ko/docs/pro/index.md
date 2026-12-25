---
title: "GitComet Pro"
navTitle: "개요"
description: "GitComet Pro가 GitComet에 무엇을 더하는지, 무엇이 필요한지, 어디서 시작하는지 안내합니다. 여섯 가지 호스팅 서비스의 풀 리퀘스트를 데스크톱에서 리뷰하고 승인할 수 있습니다."
section: pro-overview
sectionTitle: "개요"
sectionOrder: 101
order: 1
reviewedVersion: "1.1.0"
origin: ai
---

GitComet Pro는 GitComet의 유료 버전입니다. 같은 데스크톱 Git 클라이언트에 풀 리퀘스트 리뷰, 호스팅 서비스 작업 공간, 선택 사항인 AI가 더해집니다. [오픈 소스 버전 문서](/)의 모든 내용은 Pro에도 적용됩니다. 이 페이지들은 Pro에서 추가된 것만 다룹니다.

## Pro에서 추가된 기능

- **Review**는 풀 리퀘스트, 로컬 브랜치, 작업 폴더, 연결된 worktree를 로컬 Git에서 읽어 한 화면에 보여 줍니다. 파일을 검토함으로 표시하고, 줄에 의견을 남기고, 마지막에 판정을 호스팅 서비스에 게시합니다. [리뷰 받은 편지함](/pro/review/)을 참고하십시오.
- **Explore**는 승인된 모든 리모트의 풀 리퀘스트, 이슈, CI 실행을 나열하고, 호스팅 서비스가 지원하는 경우 병합, 자동 병합, 병합 대기열, 재실행을 제공합니다. [검사와 병합](/pro/review/checks-and-merging/)을 참고하십시오.
- **Forge connections**: GitHub, GitLab, Azure DevOps, Bitbucket, Gitea, Forgejo에 연결합니다. 호스팅 서비스든 자체 호스팅이든 상관없습니다. 여러 계정을 동시에 연결할 수 있습니다. [호스팅 서비스 연결하기](/pro/forge-connections/)를 참고하십시오.
- **코딩 에이전트**: Claude Code, Codex, OpenCode, Copilot CLI처럼 이미 사용 중인 에이전트가 히스토리 옆에 세션으로 나타납니다.
- **선택 사항인 AI**: 사용자가 정한 제공업체로 커밋 메시지 초안, Review의 설명, 풀 리퀘스트 AI 리뷰 보고서, 병합 충돌 도움을 받습니다. AI는 직접 켤 때까지 꺼져 있습니다. [전송되는 내용과 AI 끄기](/pro/ai/)를 참고하십시오.

## Pro에 필요한 것

- GitComet Pro 계정과 라이선스. 계정은 로그인, 라이선스, 업데이트에만 사용됩니다. [이 기기에서 활성화](/pro/get-started/activate/)를 참고하십시오.
- 무료 버전과 같은 Git 2.53 이상.
- 호스팅 서비스 기능을 사용하려면 해당 서비스의 계정. 자격 증명은 기기의 운영 체제 키체인에 저장됩니다.

저장소, 풀 리퀘스트, 의견, 호스팅 서비스 토큰은 GitComet의 서버를 거치지 않습니다. 데스크톱 앱이 호스팅 서비스와 직접 통신합니다.

## 여기서 시작

1. [GitComet Pro 설치](/pro/get-started/install/)
2. [이 기기에서 활성화](/pro/get-started/activate/)
3. [호스팅 서비스 연결하기](/pro/forge-connections/)와 [저장소 승인](/pro/forge-connections/approve-repositories/)
4. [풀 리퀘스트 리뷰하기](/pro/review/review-a-pull-request/)

버전별 릴리스 정보는 [GitComet Pro 변경 기록](https://gitcomet.dev/pro/changelog/)에 있습니다.

[GitComet Pro 참고 문서](/gitcomet-pro/)에서는 프로젝트와 프로필, 싱글 사인온, 개인정보 보호와 지원, [호스팅 서비스 지원 표](/gitcomet-pro/forge-support-matrix/)를 다룹니다.
