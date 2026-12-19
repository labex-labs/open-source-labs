#!/bin/bash
set -eu
cd /home/labex/project/git-playground
test "$(git branch --show-current)" = master
test "$(git rev-parse master)" = "$(git rev-parse origin/master)"
test "$(git rev-parse master)" = "$(git --git-dir=../remote.git rev-parse master)"
test "$(git show saved-local:idea.txt)" = 'local idea'
test "$(git show HEAD:file2.txt)" = two
test -z "$(git status --porcelain)"
