---
title: "Windows"
description: "Microsoft Store, 서명된 MSI 설치 프로그램, x86-64 또는 ARM64용 휴대용 ZIP으로 Windows에 GitComet을 설치합니다. Git 요구 사항을 확인하고 설정을 검증합니다."
section: Installation
sectionTitle: "설치"
sectionOrder: 2
order: 3
origin: ai
---

PC에 맞는 x86-64 또는 ARM64 빌드를 선택하십시오. Git 2.53 이상도 설치하십시오. GitComet은 저장소 작업에 로컬 Git 실행 파일을 사용합니다.

## Microsoft Store

{% include "store-badge.njk" %}

## MSI 설치 프로그램

서명된 MSI 설치 프로그램은 Windows에 GitComet을 설치하는 표준 방법입니다.

1. [GitComet 릴리스](https://github.com/Auto-Explore/GitComet/releases)에서 프로세서에 맞는 `.msi` 설치 프로그램을 내려받습니다.
2. 설치 프로그램을 실행합니다.
3. 설치 마법사의 단계를 따릅니다.
4. 시작 메뉴나 바탕 화면 바로 가기에서 GitComet을 실행합니다.

## 휴대용 ZIP

설치 프로그램을 실행하고 싶지 않다면 휴대용 `.zip` 버전을 사용할 수도 있습니다.

1. [GitComet 릴리스](https://github.com/Auto-Explore/GitComet/releases)에서 휴대용 `.zip` 파일을 내려받습니다.
2. 원하는 폴더에 압축을 풉니다.
3. 압축을 푼 폴더를 엽니다.
4. 그 폴더 안의 실행 파일로 GitComet을 실행합니다.

## 그래픽 렌더러

GitComet의 **Automatic** 렌더러 설정은 지원되는 경우 DirectX 12를 먼저 시도합니다. 감지나 초기화에 실패하면 DirectX 11로 시작하고, 다음 실행을 위해 이 호환성 설정을 저장합니다. GitComet 실행 중에 DirectX 12에 문제가 생기면 다시 시작하지 않고 창이 DirectX 11로 전환되며, GitComet이 같은 설정을 저장합니다.

그래픽 드라이버를 업데이트한 뒤에는 Global Settings → **General** → **Graphics** → **Graphics renderer**를 열고 **Automatic**을 선택하면 DirectX 12를 다시 시도합니다. 렌더러를 바꾸면 다시 시작해야 하며, 앱에서 **Restart now** 또는 **Later**를 선택할 수 있습니다. 드라이버나 앱을 업데이트하는 것만으로는 저장된 DirectX 11 설정이 초기화되지 않습니다.

## 확인

설치가 끝나면 GitComet이 제대로 실행되고 로컬 저장소를 열 수 있는지 확인하십시오.

`Ctrl+,`로 Global Settings를 열고 **Executables**를 선택해 감지된 Git 버전과 경로를 확인합니다. **System PATH**로 Git을 찾지 못하면 **Custom executable**을 사용하십시오.

명령줄에서 diff와 병합을 연동하려면 설치하거나 압축을 푼 앱 디렉터리에서 `gitcomet.exe setup`을 실행하거나 실행 파일의 전체 경로를 사용하십시오. [Diff 및 병합 도구](/diff-and-merge-tools/)를 참고하십시오.
