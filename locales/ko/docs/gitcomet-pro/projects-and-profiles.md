---
title: "프로젝트와 프로필"
navTitle: "프로젝트와 프로필"
description: "저장소를 프로젝트로 묶어 함께 열고, 프로젝트나 프로필마다 GitComet Pro가 커밋에 사용할 Git 이름과 이메일을 선택합니다. 프로젝트 파일로 프로젝트를 공유할 수 있습니다."
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 3
origin: ai
---

**프로젝트**는 함께 여는 저장소를 묶어 이름을 붙인 것입니다. **프로필**은 자체 기본 Git 사용자 정보를 가진 프로젝트의 모음입니다. 예를 들어 업무용 프로필과 개인 저장소용 프로필을 따로 두거나, 고객마다 하나씩 둘 수 있습니다.

프로젝트와 프로필은 Global Settings(macOS에서는 `Cmd+,`, Windows와 Linux에서는 `Ctrl+,`) → **Pro** → **Projects and profiles**에서 관리합니다.

## 프로젝트 만들기

1. **New project**를 선택하고 **Project name**을 입력하십시오.
2. **Add repository folder**로 저장소를 추가하거나, **Scan folder (absolute path)**를 입력하고 **Scan and add repositories**를 선택하여 그 폴더에 있는 모든 저장소를 추가하십시오.
3. 필요하면 프로젝트의 **Profile**, Git 사용자 정보, **Default editor**, **Forge connection**을 선택하십시오. **Use GitComet editor**와 **Inherit connection**은 기본값을 유지합니다.
4. **Save project**를 선택하십시오.

프로젝트의 저장소 하나를 **Make primary**로 **Primary repository**로 지정할 수 있습니다. **Remove from project**는 디스크에 있는 저장소는 그대로 두고 프로젝트에서만 뺍니다.

프로젝트의 모든 저장소를 현재 창에서 열려면 **Open project**를 선택하십시오.

## Git 사용자 정보

GitComet Pro에서 만드는 커밋에는 작업 중인 프로젝트의 사용자 정보가 사용됩니다.

1. 프로젝트 자체의 **Git name**과 **Git email**이 설정되어 있으면 그 값
2. 그렇지 않으면 프로필의 **Default Git name**과 **Default Git email**
3. 그것도 없으면 사용자의 Git 설정 그대로

상속하려면 필드를 비워 두십시오. 현재 창의 커밋에 사용될 사용자 정보는 아래쪽 표시줄에 표시됩니다.

## 프로필

**New profile**을 선택하고 **Profile name**, 기본 Git 사용자 정보, 필요하면 **Forge connection**을 입력한 다음 **Save profile**을 선택하십시오. Explore와 Review는 프로젝트의 호스팅 서비스 연결로 시작하고, 프로젝트가 상속하도록 설정되어 있으면 프로필의 연결로 시작합니다. 그 화면에서 다른 계정을 선택할 수도 있습니다. 프로젝트 편집기에서 프로젝트를 프로필에 지정하거나 **Unassigned**로 두십시오.

프로필이나 프로젝트를 삭제할 때는 확인을 요청합니다. 프로젝트를 삭제해도 디스크에 있는 저장소는 남고, 프로필을 삭제해도 프로젝트는 남습니다.

## 프로젝트 공유하기

**Export**는 프로젝트를 GitComet 프로젝트 파일로 저장합니다. **Import project**는 그 파일을 읽습니다. 저장하기 전에 GitComet Pro가 사용할 경로, 프로필, Git 사용자 정보를 보여 주므로 확인할 수 있습니다.

저장소 경로는 컴퓨터마다 다릅니다. 한 번에 고치려면 **Move paths from folder**를 사용하십시오. 현재 경로가 시작하는 폴더를 입력하고, **To folder**에 대신 시작할 폴더를 입력한 다음 **Update matching paths**를 선택하십시오. 저장소를 다시 찾는 데 도움이 되도록 각 저장소의 origin URL이 파일에 저장됩니다.
