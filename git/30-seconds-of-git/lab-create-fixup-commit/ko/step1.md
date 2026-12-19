# Fixup 커밋 만들기

이 단계에서는 `hello.txt`를 `file1.txt`를 추가한 변경에 포함합니다. 이 비공개 연습 이력에서만 작업하세요. 게시된 커밋을 다시 작성하면 협업자에게 문제가 생길 수 있습니다.

## 대상 커밋 찾기

```bash
cd /home/labex/project/git-playground
git --no-pager log -3 --oneline
git status --short
```

최신 제목이 `Added file2.txt`이고 그 아래에 `Added file1.txt`, `Start guide`가 이어져야 합니다. 상태 출력은 비어 있어야 합니다. 현재 대상은 `HEAD^`입니다. 커밋을 더 만들기 전에 대상 ID를 기록하세요.

```bash
target=$(git rev-parse HEAD^)
git --no-pager show -s --format='%h %s' "$target"
```

제목이 `Added file1.txt`일 때만 같은 터미널에서 계속 진행하세요.

## Fixup 만들기

```bash
printf 'hello,world\n' > hello.txt
git add hello.txt
git commit --fixup="$target"
git --no-pager log -3 --oneline
```

최신 제목은 `fixup! Added file1.txt`여야 합니다. 원래 커밋은 아직 변경되지 않았습니다. 새 커밋은 수정 사항을 어디에 포함할지 지정합니다.

## 수정 사항을 대상 커밋에 포함하기

```bash
git branch before-fixup
GIT_SEQUENCE_EDITOR=true git rebase -i --autosquash "$target^"
git --no-pager log -3 --oneline
git --no-pager show --name-only --format=%s HEAD^
git --no-pager diff before-fixup HEAD
```

rebase는 대상의 부모 다음부터 시작하므로 대상 커밋도 포함합니다. autosquash가 fixup을 대상 커밋 옆으로 이동합니다. 시퀀스 편집기는 제안된 계획을 그대로 승인합니다. `Added file1.txt` 아래에 `file1.txt`와 `hello.txt`가 함께 있는지 확인하세요. 끝 커밋은 여전히 `file2.txt`를 추가합니다. 결합한 파일 내용은 그대로이므로 마지막 diff는 비어 있어야 합니다.
