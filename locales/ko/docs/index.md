---
title: "소개"
navTitle: "소개"
description: "GitComet을 설치하고 저장소 탐색, 세밀한 스테이징, 히스토리 작업, diff 및 병합 도구, 단축키, 테마, 문제 해결 방법을 알아봅니다."
section: Introduction
sectionTitle: "소개"
sectionOrder: 1
order: 1
origin: ai
---

GitComet은 Linux, macOS, Windows용 오픈 소스 데스크톱 Git 클라이언트입니다. 저장소 히스토리를 탐색하고, 변경 사항을 검토해 스테이징하고, 커밋을 만들고, 브랜치를 관리하고, 충돌을 해결하는 데 사용합니다.

데스크톱 작업은 GitComet 계정 없이 로컬에서 이루어집니다. 가져오기, pull, 푸시는 직접 설정한 Git 리모트에 연결합니다. 오픈 소스 버전은 개인용과 상업용 모두 무료입니다.

## 여기서 시작

- [**설치**](/installation/): 패키지로 설치하거나 소스에서 빌드
- [**시작하기**](/getting-started/): 저장소 열기, 첫 커밋, Git 기초, 인증
- [**변경 사항 검토**](/getting-started/reviewing-changes/): 줄과 부분 단위 스테이징, 비교, 파일 편집기, blame
- [**Diff 및 병합 도구**](/diff-and-merge-tools/): GitComet을 `git difftool`과 `git mergetool`로 사용
- [**키보드 단축키**](/keyboard-shortcuts/): 앱, 텍스트 입력, diff 이동 단축키
- [**테마**](/themes/): 기본 제공 테마, 테마 전환, 사용자 지정 테마 JSON 번들
- [**문제 해결**](/troubleshooting/): 문제 진단

GitComet이 처음이라면 [설치](/installation/)부터 읽고 [시작하기](/getting-started/)로 이어 가십시오.

## 일상 작업

- diff를 인라인이나 나란히 보기로, 줄 단위로 또는 [Difftastic](/getting-started/reviewing-changes/#syntax-aware-diffs-with-difftastic)의 구문 인식 방식으로, 파일 하나씩 또는 [모든 파일을 한 화면에서](/getting-started/reviewing-changes/#scroll-through-all-files) 검토합니다.
- 파일 전체, 부분 또는 개별 줄을 스테이징합니다.
- 커밋, 브랜치, 태그를 서로 비교하거나 작업 폴더와 비교합니다.
- [대화형 리베이스](/getting-started/git-concepts/rebase/#interactive-rebase-in-gitcomet), 스쿼시, 커밋 빼오기로 로컬 히스토리를 정리합니다.
- [연결된 worktree](/getting-started/git-concepts/worktree/#linked-worktrees), [하위 모듈](/getting-started/git-concepts/submodules/), [스태시](/getting-started/git-concepts/stash/)를 사용합니다. 선택한 파일, 부분, 줄만 스태시할 수도 있습니다.
- 체크아웃하지 않고 [브랜치를 업데이트하거나 푸시](/getting-started/git-concepts/branch/#update-or-push-a-branch-without-checking-it-out)하고, [Git Flow](/getting-started/git-concepts/branch/#git-flow) 명령을 실행합니다.
- [대화형 병합 도구](/diff-and-merge-tools/#interactive-conflict-resolution)에서 충돌을 해결하거나, GitComet을 명령줄 difftool과 mergetool로 등록합니다.
- macOS에서는 `Cmd+P`, Windows와 Linux에서는 `Ctrl+P`로 명령 팔레트를 열어 원하는 작업을 찾습니다.

## 버전과 릴리스

이 안내서는 오픈 소스 데스크톱 앱 **GitComet 0.4.0**을 다룹니다. 작업 공간, worktree 탭 그룹, 파일 관리, Difftastic diff, Git Flow, Git LFS, git-annex, 이미지와 Mermaid 미리보기가 포함됩니다. 유료 버전인 GitComet Pro에는 호스팅 서비스 연결, 풀 리퀘스트 리뷰, AI 지원, 싱글 사인온이 추가됩니다. 설정과 사용 방법은 [GitComet Pro 안내서](/pro/)를 참고하십시오. [GitComet Pro 페이지](https://gitcomet.dev/pro/)에는 요금제와 가격이 있고, [버전 페이지](https://gitcomet.dev/#editions)에서는 각 버전을 비교합니다.

GitComet은 빠르게 발전하고 있습니다. 여기서 설명하는 기능이 설치한 앱에 없다면 앱 버전을 [변경 기록](https://gitcomet.dev/changelog/) 및 [공개된 릴리스](https://github.com/Auto-Explore/GitComet/releases)와 비교해 보십시오.

## 추가 자료

- [기능 요청 또는 버그 신고](https://github.com/Auto-Explore/GitComet/issues)
- [Discord 참여](https://discord.gg/2ufDGP8RnA)
- [GitComet으로 할 수 있는 일](https://gitcomet.dev/features/): 전체 기능 목록.
- [변경 기록](https://gitcomet.dev/changelog/): 모든 릴리스, 최신순.
