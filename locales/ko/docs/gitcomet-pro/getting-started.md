---
title: "GitComet Pro 시작하기"
navTitle: "시작하기"
description: "GitComet Pro 요금제를 선택하고, 무료 버전과 나란히 내려받아 설치하고, 컴퓨터를 계정에 연결하고, GitComet Pro를 최신 상태로 유지합니다."
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 2
origin: ai
---

GitComet Pro를 사용하려면 계정과 라이선스가 필요하고, 사용할 컴퓨터마다 한 번씩 연결해야 합니다. 계정, 라이선스, 기기, 다운로드는 [pro.gitcomet.dev/app](https://pro.gitcomet.dev/app)의 계정 앱에서 관리합니다.

## 요금제

| 요금제 | 대상 | 결제 방식 |
| --- | --- | --- |
| **개인 라이선스** | 개인 작업이든 업무든 본인의 작업. | 월간 또는 연간 구독. |
| **조직 라이선스** | 팀. 청구서는 하나이며 시트는 직접 관리합니다. | 시트당 월간 또는 연간 구독. 한 번에 2~500시트를 구매할 수 있습니다. |
| **얼리 액세스 라이선스(Early Access License)** | 제공 기간 중 얼리 액세스 초대 코드를 가진 사용자. | 일회성 결제. |

현재 가격은 [가격 페이지](https://pro.gitcomet.dev/)에 있습니다. 모든 요금제에 GitComet Pro의 모든 기능이 포함됩니다. 계정마다 컴퓨터를 최대 5대까지 연결할 수 있습니다. [이 컴퓨터 연결](#connect-this-computer)을 참고하십시오.

월간 구독은 연간 결제로 바꿀 수 있습니다. **Licence & billing**에서 **Switch to yearly**를 선택하십시오. 조직 라이선스라면 **Organisation → Seats & billing**에서 선택합니다. 연간 가격은 다음 갱신부터 적용되고, 바꿀 때는 요금이 청구되지 않으며, 그전까지는 변경을 취소할 수 있습니다.

조직 라이선스에서는 조직 관리자가 계정 앱의 **Organisation → Invitations**에서 구성원을 초대합니다. 초대를 수락한 구성원은 시트를 하나씩 차지하고 자신의 계정으로 로그인합니다. 시트와 결제는 **Organisation → Seats & billing**에 있습니다.

## 계정 만들기와 라이선스 구매

1. [pro.gitcomet.dev](https://pro.gitcomet.dev/)를 열고 계정을 만드십시오.
2. 이메일 주소를 인증하십시오. 인증해야 라이선스를 구매하고 컴퓨터를 연결할 수 있습니다.
3. 요금제를 선택하고 결제를 완료하십시오. 그러면 라이선스가 **Licence & billing**에 표시됩니다.

계정의 보안 설정에서 인증 앱이나 패스키를 2단계 인증 수단으로 추가하는 것이 좋습니다. 라이선스와 결제 정보를 보호해 줍니다.

## 다운로드 및 설치

계정 앱에서 **Download**를 열고 컴퓨터에 맞는 빌드를 선택하십시오. 다운로드 링크는 10분이 지나면 만료되며, 다운로드한 파일을 확인할 수 있도록 페이지에 모든 파일의 SHA-256 체크섬이 표시됩니다.

| 플랫폼 | 패키지 |
| --- | --- |
| Linux x86-64 및 ARM64 | `.deb`, `.rpm` 또는 `.tar.gz` |
| macOS(Apple 실리콘 및 Intel) | `.dmg` |
| Windows x86-64 및 ARM64 | `.msi` |

GitComet Pro는 무료 버전과 나란히 설치됩니다. 두 앱과 각각의 설정, 비정상 종료 로그는 따로 보관됩니다. 무료 버전이 `gitcomet`을 쓰는 곳에서 GitComet Pro는 `gitcomet-pro`를 씁니다. Linux 패키지 이름은 `gitcomet-pro`이며 `gitcomet`과 충돌하지 않습니다.

### 시스템 요구 사항

- macOS 13 이상.
- 무료 버전과 마찬가지로 `git` 2.53 이상. [설치](/installation/#requirements)를 참고하십시오.
- 컴퓨터를 연결하고 이따금 라이선스를 갱신하기 위한 인터넷 연결.

## GitComet 설정 가져오기

GitComet Pro를 처음 시작할 때 무료 버전의 설정이 있으면 **Import your GitComet settings?**라고 묻습니다. 저장소 목록, 창 레이아웃, 테마를 복사하려면 **Import settings**를, 새로 시작하려면 **Skip**을 선택하십시오.

이 과정은 복사만 하며 아무것도 옮기지 않습니다. 무료 버전 GitComet은 그대로 유지되고, GitComet Pro는 그 파일에 쓰지 않습니다. 라이선스, 기기 식별 정보, 자격 증명은 가져오지 않습니다. 이 질문은 한 번만 표시됩니다.

## 이 컴퓨터 연결

라이선스가 있는 계정에 컴퓨터를 연결할 때까지 GitComet Pro에는 저장소 대신 **Sign in to GitComet Pro**가 표시됩니다.

1. **Connect this machine**을 선택하십시오. GitComet Pro가 브라우저에서 [pro.gitcomet.dev/app/device](https://pro.gitcomet.dev/app/device)를 열고 8자리 코드를 보여 줍니다.
2. 브라우저에서 요청하면 계정에 로그인하십시오. GitComet Pro에 표시된 코드를 입력하거나 이미 입력되어 있는지 확인하고 **Connect device**를 선택하십시오. 코드는 10분 동안 유효합니다.
3. GitComet Pro로 돌아가십시오. 라이선스를 확인하고 저장소를 엽니다.

GitComet Pro는 비밀번호를 묻지 않습니다. 연결은 Global Settings(macOS에서는 `Cmd+,`, Windows와 Linux에서는 `Ctrl+,`) → **Account**에 표시되며, **Sign out**도 그곳에 있습니다.

계정 하나에 컴퓨터를 최대 5대까지 연결할 수 있습니다. 여섯 번째 컴퓨터를 연결하면 가장 오래 사용하지 않은 컴퓨터의 연결이 끊어집니다. 직접 연결을 끊으려면 계정 앱에서 **Devices**를 열고 **Revoke**를 선택하십시오.

## 라이선스 확인과 오프라인 작업

GitComet Pro는 백그라운드에서 라이선스를 확인하고 자동으로 갱신합니다. Global Settings → **Account**에 라이선스 유형과 마지막으로 갱신한 시점이 표시됩니다. 갱신이 계속 실패하면 패널에 남은 시간과 함께 **Renewing**이 표시됩니다.

라이선스는 만료될 때까지 오프라인에서도 작동합니다.

- 구독은 마지막 확인 후 최대 3일
- 얼리 액세스 라이선스는 마지막 확인 후 최대 90일

구독 결제가 실패해도 결제를 다시 시도하는 동안 라이선스가 3일 더 작동합니다.

GitComet Pro가 라이선스를 사용할 수 없으면 이유를 알려 줍니다.

| 메시지 | 해결 방법 |
| --- | --- |
| **No licence on this account** | 라이선스를 구매하거나 빈 시트가 있는 조직의 초대를 수락한 다음, **Open account**를 선택하거나 다시 확인하십시오. |
| **Licence expired** | 라이선스가 만료되었고 갱신할 수 없었습니다. 인터넷에 연결하고 **Retry now**를 선택하십시오. |
| **Licence refused** | 이 컴퓨터에서 라이선스를 검증할 수 없었습니다. 다시 로그인하여 새 라이선스를 받으십시오. |
| **Offline** | GitComet Pro에 연결할 수 없었고 사용할 수 있는 저장된 라이선스도 없습니다. 인터넷에 연결하고 **Retry now**를 선택하십시오. |

## 업데이트

GitComet Pro는 컴퓨터가 로그인되어 있는 동안 하루에 한 번 새 버전을 확인합니다. 새 버전이 있으면 아래쪽 표시줄에 알려 주고, Global Settings → **Account** → **Updates**에 새 버전과 **Download** 버튼이 표시됩니다. **Check now**는 바로 확인합니다.

**Download**의 진행 상황은 카드에 표시되며 **Cancel**로 취소할 수 있습니다. GitComet Pro가 패키지의 SHA-256 체크섬을 확인한 뒤 **Open package**를 표시하면, 설치 프로그램을 실행하여 업데이트를 마칩니다.

Linux의 `.tar.gz` 설치는 그 자리에서 업데이트됩니다. **Replace binaries**에는 바꿀 폴더와 파일이 표시됩니다. 내용을 확인하고 **Replace binaries**를 선택하십시오. 새 버전을 시작하려면 **Restart now**를 선택하십시오. 이전 실행 파일은 같은 위치에 `gitcomet-pro.previous`로 보관됩니다. **Later**를 선택하면 아래쪽 표시줄에 **Restart to finish updating**이 표시됩니다.

## 제거

먼저 Global Settings → **Account**에서 로그아웃하거나 계정 앱의 **Devices**에서 컴퓨터를 해제하십시오. 그러면 5대 한도에서 빠집니다. 그런 다음 앱을 제거하십시오.

- **Linux:** `sudo apt remove gitcomet-pro` 또는 `sudo dnf remove gitcomet-pro`를 실행합니다. `.tar.gz`로 설치했다면 압축을 푼 폴더를 삭제합니다.
- **macOS:** GitComet Pro를 응용 프로그램 폴더에서 휴지통으로 옮깁니다.
- **Windows:** **Settings → Apps → Installed apps**에서 GitComet Pro를 제거합니다.

GitComet Pro를 제거해도 무료 버전과 그 설정은 그대로입니다. 호스팅 서비스 자격 증명은 각 연결을 제거할 때까지 운영 체제의 키체인에 남아 있습니다. [호스팅 서비스 연결](../forge-connections/#reconnect-disable-or-remove-a-connection)을 참고하십시오.
