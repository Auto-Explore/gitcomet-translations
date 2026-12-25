---
title: "저장소 승인"
navTitle: "저장소 승인"
description: "GitComet Pro의 호스팅 서비스 기능이 이 기기에서 사용할 수 있는 저장소를 선택하고, 승인이 제한하는 것과 제한하지 않는 것을 알아봅니다."
section: pro-forge-connections
sectionTitle: "호스팅 서비스 연결"
sectionOrder: 103
order: 2
reviewedVersion: "1.0.0"
origin: ai
---

호스팅 서비스 연결에서는 보통 많은 저장소를 볼 수 있습니다. GitComet Pro는 이 기기에서 승인한 저장소만 사용합니다. 처음부터 승인된 저장소는 없으며, 다시 연결하면 승인이 지워집니다.

## 저장소 승인하기

1. Global Settings → **Forge connections**를 열고 연결을 선택합니다.
2. GitComet은 호스팅 서비스가 제공하는 저장소를 **Repository access** 아래에 표시합니다. **Filter repositories**나 **Load more repositories**로 원하는 저장소를 찾습니다.
3. 저장소를 선택하여 승인합니다. **Approved**라고 표시됩니다.

목록에 저장소가 없으면 **Verify repository URL**을 선택하고 주소를 붙여 넣습니다. 확인은 연결에서 그 저장소에 접근할 수 있는지만 검사하며 승인하지는 않습니다. 확인한 뒤 저장소를 선택하여 승인하십시오.

**Refresh repositories**는 목록을 다시 불러옵니다. GitHub App이 접근할 수 있는 저장소를 바꾼 뒤에 사용합니다. 승인은 그대로 유지됩니다.

승인을 해제하려면 승인된 저장소를 선택하고 **Remove approval for this repository?**에서 확인합니다.

## 저장소가 승인되지 않은 경우

연결의 저장소 목록에서 승인되지 않은 저장소에는 **Not approved on this device**가 표시됩니다. 그 저장소와 일치하는 로컬 저장소에서는 Explore의 Pull requests, Issues, Actions에도 같은 설명과 연결 설정으로 가는 바로 가기가 표시되고, Review에는 해당 풀 리퀘스트가 표시되지 않습니다. 승인하기 전에는 그 저장소에 대해 호스팅 서비스에 아무것도 요청하지 않습니다.

저장소의 리모트가 둘 이상의 계정에 있는 승인된 저장소와 일치하면, GitComet은 저장소 메뉴나 **Choose repository**에서 하나를 선택하도록 요청합니다.

## 승인의 적용 범위

승인은 GitComet Pro의 호스팅 서비스 기능이 하는 일을 제한합니다. 풀 리퀘스트 목록 표시, 리뷰와 검사 읽기, 의견과 판정 게시, 병합이 여기에 해당합니다. 다음은 바뀌지 않습니다.

- 호스팅 서비스에 있는 토큰이나 앱의 권한
- Git이 가져오기, pull, 푸시에 사용하는 자격 증명
- 직접 실행하는 코딩 에이전트가 접근할 수 있는 범위

더 안전하게 보호하려면 호스팅 서비스에서도 접근을 제한하십시오. GitHub App을 선택한 저장소에만 설치하거나, 세분화된 토큰 또는 프로젝트 범위의 토큰을 사용합니다.
