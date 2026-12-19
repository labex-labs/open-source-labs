#!/bin/bash
set -eu
cd /home/labex/project/git-playground
test -f ../hang-subjects.txt
printf 'Added file2.txt\nAdded file1.txt\n' | cmp - ../hang-subjects.txt
