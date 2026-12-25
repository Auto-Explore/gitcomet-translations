---
title: "승인 또는 변경 요청"
navTitle: "승인과 변경 요청"
description: "GitComet Pro에서 Comment, Approve, Request changes 중 하나로 리뷰를 완료하고, 호스팅 서비스마다 받아들이는 판정을 확인합니다."
section: pro-review
sectionTitle: "리뷰"
sectionOrder: 104
order: 4
reviewedVersion: "1.1.0"
origin: ai
---

풀 리퀘스트를 다 읽었으면 리뷰를 완료하여 판정, 요약, 모든 초안을 하나의 리뷰로 호스팅 서비스에 보내십시오.

## 리뷰 완료하기

1. 제목 영역에서 **Finish review**를 선택합니다. 마지막 파일을 직접 표시해도 열립니다.
2. 요약에서 아직 검토하지 않은 파일 수, 열려 있는 스레드 수, 게시될 초안 의견 수를 확인합니다.
3. 판정을 선택합니다: **Comment**, **Approve**, **Request changes**. 이 풀 리퀘스트에 대해 호스팅 서비스가 받아들이는 판정만 제공됩니다.
4. 원하면 요약을 작성합니다.
5. **Finish review**를 선택합니다. 판정, 요약, 초안이 호스팅 서비스에 게시됩니다.

판정은 읽고 있는 리비전에 적용됩니다. 제출해도 병합되지는 않습니다. [검사와 병합](/pro/review/checks-and-merging/)을 참고하십시오.

**Exit review**는 판정 없이 리뷰를 끝내고 아무것도 게시하지 않습니다.

완료하면 **Discussion** 탭에 **You approved this**나 **You asked for changes**처럼 리뷰 결과가 표시됩니다. **Open pull request page**는 풀 리퀘스트를 Explore에서 열며, 그곳에서 병합할 수 있습니다.

판정을 바꾸려면 다른 판정으로 리뷰를 다시 완료하십시오.

## 호스팅 서비스별 판정

버전별 지원 내용은 [호스팅 서비스 지원 표](/gitcomet-pro/forge-support-matrix/)를 참고하십시오.

| 호스팅 서비스 | 제공되는 판정 |
| --- | --- |
| GitHub 및 GitHub Enterprise | Comment, Approve, Request changes |
| GitLab | Comment, Approve. GitLab 18.11 이상에서는 Request changes도 제공됩니다. |
| Azure DevOps | Comment, Approve |
| Bitbucket Cloud | Comment, Approve, Request changes |
| Bitbucket Data Center | Comment, Approve, Request changes(**Needs work**로 기록) |
| Gitea와 Forgejo | Comment, Approve, Request changes |

GitHub에서 풀 리퀘스트 작성자는 자신의 풀 리퀘스트에 의견만 달 수 있고, 초안 풀 리퀘스트도 의견만 받습니다. 두 경우 모두 GitComet은 **Comment**만 제공합니다. 사용자가 누구인지는 연결의 레이블이 아니라 연결에 사용된 호스팅 서비스 계정으로 판단합니다.

## 호스팅 서비스가 없는 경우

브랜치, worktree, 범위에는 보낼 호스팅 서비스가 없습니다. **Finish review**는 세 가지 결정을 모두 제공하고, **Record decision**은 읽은 내용과 함께 결정을 기기에 보관합니다.
