# 손실된 파일 찾기

`git-playground` 저장소에서 프로젝트를 진행하던 중 파일 몇 개가 사라진 것을 발견했습니다. 언제 삭제되었는지, 어떻게 복구해야 하는지 모르는 상황입니다. Git을 사용하여 저장소에서 손실된 파일과 커밋을 찾아보세요.

1. `git-playground` 저장소를 복제하세요.

```shell
git clone https://github.com/labex-labs/git-playground.git
```

2. 저장소 디렉터리로 이동하여 Git 커밋에 사용할 이름과 이메일 주소를 설정하세요.

```shell
cd git-playground
git config --global user.name "your-username"
git config --global user.email "your-email"
```

3. `one-branch`라는 브랜치를 만들어 전환하세요. `file2.txt`를 삭제하고 "Remove file2"라는 메시지로 커밋하세요.

```shell
git checkout -b one-branch
git rm file2.txt
git commit -m "Remove file2"
```

4. `master` 브랜치로 돌아가 `one-branch` 브랜치를 삭제하세요.

```shell
git checkout master
git branch -D one-branch
```

5. `git fsck --lost-found` 명령을 실행하여 손실된 파일과 커밋을 찾으세요.

```shell
git fsck --lost-found
```

6. `.git/lost-found` 디렉터리를 살펴보고 복구된 파일이 있는지 확인하세요.

```shell
ls .git/lost-found
```

7. 파일을 찾았다면 내용을 살펴보고 사라진 파일이 맞는지 확인하세요.

`ls .git/lost-found` 명령을 실행하면 다음과 같이 출력됩니다.

```shell
commit
```
