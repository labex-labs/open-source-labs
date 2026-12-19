# 현재 상태 보기

이 단계에서는 현재 브랜치와 파일 상태를 읽은 다음 스테이징이 보고서를 어떻게 바꾸는지 확인합니다.

```bash
cd /home/labex/project/git-playground
git status
git status --short
```

긴 출력에서 `master`를 찾으세요. 짧은 형식에서는 `README.md` 앞에 공백과 `M`이 표시되고 `notes.txt` 앞에는 물음표 두 개가 표시되어야 합니다. 첫 번째 열은 현재 커밋을 기준으로 인덱스의 상태를 나타냅니다. 두 번째 열은 인덱스를 기준으로 작업 트리의 상태를 나타냅니다. `??` 쌍은 새로 추가된 추적되지 않은 경로를 표시합니다.

## 두 열 비교하기

추적 중인 파일만 스테이징한 다음 작업 복사본에 줄을 하나 더 추가합니다.

```bash
git add README.md
printf 'local draft\n' >> README.md
git status --short
git --no-pager diff --cached
git --no-pager diff
```

`MM README.md`가 표시되는지 확인합니다. 캐시된 diff에는 `hello,labex`가 표시되고, 스테이징되지 않은 diff에는 `local draft`가 표시됩니다. 추적되지 않은 파일은 어느 diff에도 나타나지 않습니다.

## 현재 상태 저장하기

```bash
git status --porcelain=v1 > ../status.txt
cat ../status.txt
```

파일은 저장소 바깥에 있으므로 자기 자신의 보고서에 항목을 추가하지 않습니다. 두 줄을 비교하고 변경 사항은 그대로 두세요.

```text
MM README.md
?? notes.txt
```
