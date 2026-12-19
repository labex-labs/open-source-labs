#!/bin/bash
set -eu
mkdir -p /home/labex/project
cd /home/labex/project
test ! -e git-playground
git init -q -b master git-playground
cd git-playground
git config user.name "Practice Author"
git config user.email "practice@example.com"
printf 'Practice\n' > README.md
git add README.md
git commit -qm "Start guide"
printf 'temporary\n' > new-file.txt
printf 'keep this\n' > notes.txt
