# 이력을 다시 작성한 뒤 원격 브랜치 업데이트하기

이 단계에서는 격리된 연습용 원격 저장소의 마지막 커밋을 교체합니다. 다시 작성하기로 합의한 비공개 브랜치에서만 이 절차를 사용하세요. 공유 이력에서는 추가 수정 커밋을 우선 고려합니다.

## 예상 원격 끝 커밋 확인하기

```bash
cd /home/labex/project/git-playground
git remote -v
git status --short --branch
```

원격이 `../remote.git`이고 현재 브랜치가 `master`이며 파일 변경이 없는지 확인하세요. 다르면 중단합니다. 이 실습에서는 호스팅 계정을 사용하지 않습니다.

```bash
git fetch origin
expected=$(git rev-parse origin/master)
git --no-pager log -1 --oneline "$expected"
git branch before-amend
```

최신 제목이 `Added file2.txt`인지 확인합니다. 이 터미널을 열어 두세요. 변수 `expected`에는 검토한 정확한 커밋이 들어 있습니다.

## 제목 다시 작성하기

```bash
git commit --amend -qm "Update file2.txt"
git --no-pager log --oneline --left-right origin/master...master
git --no-pager diff origin/master master
```

양쪽에 서로 다른 커밋이 하나씩 있고 파일 차이는 없어야 합니다. 일반 푸시는 빨리 감기가 아닌 이 업데이트를 거부합니다.

## Lease를 사용해 푸시하기

Lease는 원격 브랜치가 검토한 ID를 계속 가리키는 경우에만 푸시를 허용합니다. 실패하면 중단하고 다른 변경 사항을 확인하세요. 거부를 피하려고 예상 값을 바꾸거나 무조건 강제 푸시하지 마세요.

```bash
git push --force-with-lease=refs/heads/master:"$expected" origin HEAD:refs/heads/master
git --git-dir=../remote.git --no-pager log -1 --oneline master
git --no-pager log -1 --oneline before-amend
```

원격에는 `Update file2.txt`, 백업 브랜치에는 `Added file2.txt`가 있어야 합니다. Lease는 원격 끝 커밋의 변경 여부를 확인하지만, 이력 재작성이 협업자에게 적절한지는 판단하지 않습니다.
