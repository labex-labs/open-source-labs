#!/bin/bash
set -eu
cd /home/labex/project/git-playground
test "$(git rev-list --count HEAD)" = 2
test "$(git log -1 --format=%s)" = 'Added file1.txt and file2.txt'
test "$(git show HEAD:file1.txt)" = one
test "$(git show HEAD:file2.txt)" = two
git diff --quiet before-squash HEAD
