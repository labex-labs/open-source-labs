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
printf 'one\n' > file1.txt
git add file1.txt
git commit -qm "Added file1.txt"
printf 'two\n' > file2.txt
git add file2.txt
git commit -qm "Added file2.txt"
git init -q --bare -b master ../remote.git
git remote add origin ../remote.git
git push -qu origin master
git switch -qc local-start HEAD~2
git branch -f master HEAD
git switch -q master
printf 'local idea\n' > idea.txt
git add idea.txt
git commit -qm "Keep a local idea"
