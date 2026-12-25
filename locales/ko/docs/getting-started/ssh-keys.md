---
title: "SSH 키"
description: "SSH 키가 원격 Git 저장소에 안전한 인증을 제공하는 방식과 키 관리 방법을 알아봅니다."
section: Getting Started
sectionTitle: "시작하기"
sectionOrder: 3
order: 4
origin: ai
---

SSH 키를 사용하면 작업할 때마다 비밀번호를 입력하지 않고도 원격 Git 저장소에 안전하게 인증할 수 있습니다.

SSH는 네트워크로 비밀번호를 보내는 대신 암호화 키를 사용해 사용자의 컴퓨터가 원격 서비스에 접근할 권한이 있음을 증명합니다.

## GitComet에서의 SSH

GitComet은 SSH 리모트에 로컬 Git 및 SSH 설정을 사용합니다. 복제, 가져오기, pull, 푸시를 할 때 앱에서 인증, 개인 키 암호, 호스트 확인 요청이 표시될 수 있습니다. 각 요청은 알림으로 나타나며 응답할 때까지 유지됩니다.

키 기반 인증을 원하면 `git@github.com:example/project.git` 같은 SSH 리모트 URL을 사용하십시오. HTTPS URL은 Git 호스팅 서비스의 HTTPS 인증과 자격 증명 도우미를 사용합니다. SSH 키를 바꾸어도 HTTPS 리모트가 사용하는 자격 증명은 바뀌지 않습니다.

GitHub, GitLab, Azure DevOps, Bitbucket, Gitea, Forgejo의 단계별 설정은 [Git 호스팅 서비스용 SSH 키](/getting-started/ssh-keys-for-git-hosts/)를 참고하십시오.

아래 명령은 터미널에서 OpenSSH로 키를 관리합니다. Windows에서는 셸 예제를 Git Bash에서 실행하거나, 설치된 SSH에 맞는 경로와 명령을 사용하십시오.

## SSH 키 기초

SSH 인증은 키 한 쌍을 사용합니다.

- **개인 키**: `~/.ssh/id_ed25519`처럼 로컬 컴퓨터에 저장됩니다
- **공개 키**: GitHub 같은 Git 호스팅 서비스에 추가합니다

`.pub` 확장자는 키 파일이 공개 키임을 나타냅니다. 예를 들어 `~/.ssh/id_ed25519.pub`은 `~/.ssh/id_ed25519`에 해당하는 공개 키입니다.

개인 키는 신뢰하는 기기에만 두어야 합니다.

공개 키는 인증하려는 Git 서비스와 공유해도 됩니다.

## SSH 키 관리

### 키 보기

먼저 컴퓨터에 SSH 키가 이미 있는지 확인하십시오.

대부분의 시스템에서 SSH 키는 `~/.ssh/` 디렉터리에 저장됩니다.

기존 공개 키의 유형, 지문, 주석을 확인하는 명령은 다음과 같습니다.

```bash
ssh-keygen -lf ~/.ssh/id_ed25519.pub
```

### 새 키 생성

아직 키가 없거나 다른 컴퓨터나 계정에 별도의 키가 필요할 때 새 키를 생성하십시오.

Ed25519는 오늘날 Git 인증에 널리 쓰이는 기본 선택입니다.

```bash
ssh-keygen -t ed25519 -C "your_email@example.com"
```

### 기존 키 가져오기

다른 환경에서 쓰던 SSH 키 쌍이 있다면 새로 만들지 않고 가져올 수 있습니다.

개인 키를 안전하게 보관하고, 짝이 되는 공개 키가 사용하는 Git 서비스에 추가되어 있는지 확인하십시오.

```bash
mkdir -p ~/.ssh
chmod 700 ~/.ssh
cp /path/to/id_ed25519 ~/.ssh/id_ed25519
cp /path/to/id_ed25519.pub ~/.ssh/id_ed25519.pub
chmod 600 ~/.ssh/id_ed25519
chmod 644 ~/.ssh/id_ed25519.pub
```

### 공개 키 복사

Git 호스팅 서비스에서 SSH 키를 요구할 때 필요한 것은 **공개** 키 파일의 내용입니다.

```bash
cat ~/.ssh/id_ed25519.pub
```

그 공개 키를 Git 호스팅 서비스의 계정 SSH 키에 추가하십시오. 키가 암호로 보호되어 있다면 실행 중인 SSH 에이전트에 로드할 수 있습니다.

```bash
ssh-add ~/.ssh/id_ed25519
```

GitComet이 계속 입력을 요청하거나 인증에 실패하면 터미널과 같은 SSH 에이전트와 키 설정에 접근할 수 있는지 확인하십시오. 처음 연결할 때는 호스트 지문을 Git 호스팅 서비스가 공개한 지문과 비교한 뒤 수락하십시오.

### 키 내보내기

신뢰하는 다른 시스템으로 옮기거나 백업을 만들 때만 키를 내보내십시오.

내보낸 개인 키는 민감한 비밀 정보로 다루십시오.

```bash
cp ~/.ssh/id_ed25519 /path/to/backup/id_ed25519
cp ~/.ssh/id_ed25519.pub /path/to/backup/id_ed25519.pub
```

### 키 삭제

더 이상 사용하지 않는 키는 삭제하십시오. 기기를 폐기했거나 접근 권한을 없애야 할 때 특히 중요합니다.

키를 삭제할 때는 등록해 둔 모든 Git 호스팅 서비스에서도 해당 공개 키를 제거하십시오.

```bash
rm ~/.ssh/id_ed25519 ~/.ssh/id_ed25519.pub
```
