# 로컬 Master 브랜치를 원격과 일치하도록 재설정하기

이 단계에서는 별도의 참조에 자신의 커밋을 보존하면서 로컬 `master`를 `origin/master`와 일치시킵니다. 이 일회용 저장소에서만 작업하세요.

## 대상 확인하기

```bash
cd /home/labex/project/git-playground
git remote -v
git status --short --branch
```

두 주소가 모두 `../remote.git`이고 브랜치가 `master`인지 확인합니다. 파일 변경 사항이 있으면 중단하세요. 백업 브랜치는 커밋된 작업만 보호합니다.

```bash
git fetch origin
git --no-pager log --oneline origin/master..master
git --no-pager log --oneline master..origin/master
git branch saved-local
```

로컬 브랜치에는 `Keep a local idea`가 있습니다. 원격 쪽에는 `Added file2.txt`와 `Added file1.txt`가 있습니다. 이제 `saved-local` 브랜치가 로컬 끝 커밋을 보존합니다. 공유 프로젝트에서 두 작업 흐름을 모두 합치려면 병합이나 rebase를 고려하세요.

## 가져온 스냅샷과 일치시키기

하드 리셋은 추적 중인 경로의 스테이징된 변경과 스테이징되지 않은 변경을 버립니다. 방해가 되는 추적되지 않은 파일도 제거할 수 있습니다. 중요한 작업은 사용 전에 백업하세요.

```bash
git reset --hard origin/master
git rev-list --left-right --count master...origin/master
git status --short
git --no-pager show saved-local:idea.txt
```

두 개의 커밋 수는 모두 `0`이어야 합니다. 상태 출력에는 변경된 파일이 없어야 합니다. 작업 트리에는 더 이상 `idea.txt`가 없지만 마지막 명령은 저장된 커밋의 `local idea`를 계속 출력합니다. 푸시는 필요하지 않았습니다.
