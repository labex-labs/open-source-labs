#!/bin/bash
set -eu
cd /home/labex/project/git-playground
test "$(git rev-parse HEAD)" = "$(git --git-dir=../remote.git rev-parse master)"
test "$(git log -1 --format=%s)" = 'Update file2.txt'
test "$(git log -1 --format=%s before-amend)" = 'Added file2.txt'
test "$(git rev-parse HEAD^)" = "$(git rev-parse before-amend^)"
git diff --quiet before-amend HEAD
