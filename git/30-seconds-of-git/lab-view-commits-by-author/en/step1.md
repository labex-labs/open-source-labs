# View Commits by Author

In this step, you will find both commits by Hang and save their subjects outside the repository.

```bash
cd /home/labex/project/git-playground
git --no-pager log --format='%an | %cn | %s'
```

The fields are author, committer and subject. Find the two rows where `Hang` wrote the change but `Practice Author` recorded it. The initial commit has a different author.

## Filter by Author

```bash
git --no-pager log --author="Hang" --oneline
git --no-pager log --committer="Hang" --oneline
```

Expect two lines from the first command and none from the second. The author filter matches a pattern in the author identity. A common name can match several people, so use a more specific pattern when necessary.

## Save a Report

```bash
git log --author='<hang@example[.]com>' --format='%s' > ../hang-subjects.txt
cat ../hang-subjects.txt
```

The brackets around the dot make it literal in the pattern. The angle brackets limit the match to the email address. Check that the newest subject appears first.

```text
Added file2.txt
Added file1.txt
```
