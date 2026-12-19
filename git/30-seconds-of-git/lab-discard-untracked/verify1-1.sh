#!/bin/bash
set -eu
cd /home/labex/project/git-playground
test ! -e new-file.txt
test "$(cat notes.txt)" = "keep this"
test "$(git status --porcelain)" = '?? notes.txt'
test "$(git rev-list --count HEAD)" = 1
