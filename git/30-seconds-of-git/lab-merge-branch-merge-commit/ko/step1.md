# 브랜치를 병합 커밋으로 병합하기

이 단계에서는 기능 브랜치에서 변경 사항 하나를 만들고 이를 `master`에 병합합니다. 준비된 저장소에는 커밋 하나가 있습니다.

## 기능 브랜치 만들기

```bash
cd /home/labex/project/git-playground
git switch -c feature-branch
printf 'New line\n' >> README.md
git add README.md
git commit -qm "Add new line to README.md"
git --no-pager log --oneline --decorate
```

새 커밋에서 `feature-branch`를 찾으세요. `master`는 여전히 부모 커밋을 가리킵니다. 일반 병합을 하면 `master`를 기능 브랜치의 끝으로 바로 이동할 수 있습니다. 이를 빨리 감기라고 합니다.

## 병합 커밋 만들기

```bash
git switch master
git merge --no-ff feature-branch -m "Merge feature-branch"
git --no-pager log --graph --oneline --decorate
git --no-pager show -s --format='%P' HEAD
cat README.md
```

`--no-ff` 옵션은 빨리 감기가 가능해도 병합 커밋을 만들도록 요청합니다. 한 줄에 부모 ID 두 개가 표시되는지 확인합니다. 첫 번째는 이전 `master`의 끝 커밋이고 두 번째는 `feature-branch`의 끝 커밋입니다. 파일의 마지막 줄은 `New line`이어야 합니다.

```bash
git --no-pager diff HEAD^1 HEAD -- README.md
git --no-pager diff HEAD^2 HEAD -- README.md
```

첫 번째 diff에는 추가된 줄이 표시됩니다. 병합된 파일이 기능 브랜치 버전과 같으므로 두 번째 diff는 비어 있어야 합니다.
