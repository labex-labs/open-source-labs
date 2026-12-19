# 대화형 Rebase 수행하기

이 단계에서는 비공개 브랜치의 최신 커밋 두 개를 합칩니다. 준비된 저장소에서만 이력 재작성을 수행하세요.

## 시작 상태 검토하기

```bash
cd /home/labex/project/git-playground
git --no-pager log -3 --oneline
git status --short
git branch before-squash
```

최신 두 제목이 `Added file2.txt`, `Added file1.txt` 순서인지 확인합니다. 상태에 변경 사항이 있으면 중단하세요. `before-squash` 브랜치는 원래 커밋을 보존합니다.

## Rebase 계획하기

대화형 명령 `git rebase -i HEAD~2`는 해당 커밋을 오래된 순서부터 나열합니다. 첫 번째 줄의 `pick`은 그대로 둡니다. 두 번째 동작을 `squash`로 바꾸면 앞선 커밋과 합쳐집니다. 그러면 Git이 메시지 편집기를 엽니다.

다음 명령은 이 정확한 이력에서 GNU `sed`로 두 편집기 작업을 수행합니다. 한 번만 실행하세요. 두 번째 동작을 바꾸고 결합된 제목을 입력합니다.

```bash
GIT_SEQUENCE_EDITOR="sed -i '2s/^pick /squash /'" GIT_EDITOR="sed -i -e '1c Added file1.txt and file2.txt' -e '2,\$d'" git rebase -i HEAD~2
```

Git이 충돌로 멈추면 `git status`를 확인합니다. 충돌을 해결하고 영향을 받은 파일을 스테이징한 다음 `git rebase --continue`를 사용하세요. 진행 중인 rebase를 취소하려면 `git rebase --abort`를 사용합니다.

## 결과 비교하기

```bash
git --no-pager log --oneline
git --no-pager show --name-only --format=%s HEAD
git --no-pager diff before-squash HEAD
```

`Start guide` 위에 `Added file1.txt and file2.txt`가 있는 커밋 두 개만 남아야 합니다. 새 제목 아래에 파일 이름 두 개가 모두 표시되는지 확인하세요. 마지막 명령은 차이를 출력하지 않아야 합니다. 다시 작성하면 커밋 ID가 바뀌므로 공유 브랜치의 이력을 바꾸기 전에 협업자와 조율하세요.
