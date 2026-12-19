#!/bin/bash
set -eu
cd /home/labex/project/git-playground
test -f ../status.txt
printf 'MM README.md\n?? notes.txt\n' | cmp - ../status.txt
git status --porcelain=v1 | cmp - ../status.txt
test "$(git show :README.md | tail -1)" = 'hello,labex'
test "$(tail -1 README.md)" = 'local draft'
