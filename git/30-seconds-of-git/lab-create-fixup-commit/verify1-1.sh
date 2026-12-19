#!/bin/bash
set -eu
cd /home/labex/project/git-playground
test "$(git rev-list --count HEAD)" = 3
test "$(git show HEAD^:hello.txt)" = 'hello,world'
test "$(git show HEAD^:file1.txt)" = one
test "$(git diff --name-only HEAD^ HEAD)" = file2.txt
test "$(git log -1 --format=%s HEAD^)" = 'Added file1.txt'
git diff --quiet before-fixup HEAD
