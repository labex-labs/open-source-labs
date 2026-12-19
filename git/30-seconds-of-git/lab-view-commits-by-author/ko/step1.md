# 작성자별 커밋 보기

이 단계에서는 Hang이 작성한 두 커밋을 찾아 저장소 바깥에 제목을 저장합니다.

```bash
cd /home/labex/project/git-playground
git --no-pager log --format='%an | %cn | %s'
```

각 필드는 작성자, 커미터, 제목 순서입니다. 변경은 `Hang`이 작성하고 `Practice Author`가 기록한 두 행을 찾으세요. 최초 커밋의 작성자는 다릅니다.

## 작성자로 필터링하기

```bash
git --no-pager log --author="Hang" --oneline
git --no-pager log --committer="Hang" --oneline
```

첫 번째 명령은 두 줄을, 두 번째 명령은 아무 줄도 출력하지 않아야 합니다. 작성자 필터는 작성자 신원에서 패턴을 찾습니다. 흔한 이름은 여러 사람과 일치할 수 있으므로 필요하면 더 구체적인 패턴을 사용하세요.

## 보고서 저장하기

```bash
git log --author='<hang@example[.]com>' --format='%s' > ../hang-subjects.txt
cat ../hang-subjects.txt
```

점 주위의 대괄호는 패턴에서 점을 문자 그대로 취급하게 합니다. 꺾쇠괄호는 이메일 주소와 일치하는 범위를 제한합니다. 최신 제목이 먼저 표시되는지 확인하세요.

```text
Added file2.txt
Added file1.txt
```
