# 추적되지 않은 변경 사항 버리기

이 단계에서는 Git이 삭제하려는 항목을 정확히 확인한 후 추적되지 않은 파일 하나를 제거합니다.

```bash
cd /home/labex/project/git-playground
git status --short
cat new-file.txt notes.txt
```

각 경로 옆의 물음표 두 개는 파일이 추적되지 않는다는 뜻입니다. 첫 번째 파일에는 `temporary`가 들어 있습니다. `keep this`가 들어 있는 두 번째 파일은 보존하세요.

## 정리 미리 보기

```bash
git clean -n -- new-file.txt
```

`Would remove new-file.txt`가 표시되는지 확인합니다. 다른 항목이 보이면 중단하세요. `-n` 옵션은 삭제를 미리 보기만 합니다. 자신의 프로젝트에서는 먼저 중요한 추적되지 않은 작업을 백업하세요. Git은 한 번도 저장하지 않은 파일을 복구할 수 없습니다.

## 연습 파일만 제거하기

미리 확인한 것과 같은 경로를 사용해 준비된 디렉터리에서만 다음 명령을 실행합니다.

```bash
git clean -f -- new-file.txt
git status --short
cat notes.txt
```

`-f` 옵션은 삭제를 허용합니다. `?? notes.txt`와 `keep this` 텍스트가 예상됩니다. `--` 뒤의 경로가 작업 범위를 제한합니다. 경로를 지정하지 않은 정리는 다른 추적되지 않은 파일도 제거할 수 있습니다.
