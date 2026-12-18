# 1단계 풀이

이 과제를 해결하려면 먼저 커밋이 ‘사라진’ 상황을 만든 뒤 `git fsck`로 해당 커밋을 찾습니다. 다음 순서대로 진행하세요.

1.  `git-playground` 저장소로 이동하여 Git 커밋에 사용할 이름과 이메일 주소를 설정합니다.

    ```shell
    cd /home/labex/project/git-playground
    git config --global user.name "labex"
    git config --global user.email "labex@labex.io"
    ```

2.  새 브랜치 `one-branch`를 만들고 해당 브랜치로 전환합니다.

    ```shell
    git checkout -b one-branch
    ```

3.  새 브랜치에서 `file2.txt`를 삭제한 다음 변경 사항을 커밋합니다. 이때 새 커밋 객체가 생성됩니다.

    ```shell
    git rm file2.txt
    git commit -m "Remove file2"
    ```

4.  `master` 브랜치로 돌아갑니다.

    ```shell
    git checkout master
    ```

5.  `one-branch` 브랜치를 삭제합니다. 이 브랜치만 `file2.txt`를 삭제한 커밋을 가리키고 있었습니다. 브랜치를 삭제하면 해당 커밋을 가리키는 브랜치가 없어져 댕글링 커밋이 됩니다.

    ```shell
    git branch -D one-branch
    ```

6.  `git fsck --lost-found`를 실행합니다. 이 명령은 방금 사라진 커밋과 같은 댕글링 객체를 찾아 `.git/lost-found` 디렉터리에 기록합니다.

    ```shell
    git fsck --lost-found
    ```

7.  마지막으로 `.git/lost-found` 디렉터리의 내용을 나열하여 사라진 커밋을 찾았는지 확인합니다. `commit` 디렉터리가 표시되어야 합니다.

    ```shell
    ls .git/lost-found
    ```
