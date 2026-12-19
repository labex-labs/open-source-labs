#!/bin/bash
set -eu
cd /home/labex/project/git-playground
test "$(git branch --show-current)" = master
test "$(git show -s --format=%P HEAD | wc -w)" -eq 2
test "$(git rev-parse HEAD^2)" = "$(git rev-parse feature-branch)"
test "$(git rev-parse HEAD^1)" = "$(git rev-parse feature-branch^)"
test "$(git show HEAD:README.md | tail -1)" = 'New line'
git diff --quiet HEAD^2 HEAD -- README.md
