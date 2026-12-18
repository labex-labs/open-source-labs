#!/bin/bash
set -eu
cd /home/labex/project
actual=$(/usr/local/go/bin/go run number-parsing.go)
expected='1.234
123
456
789
135
strconv.Atoi: parsing "wat": invalid syntax'
test "$actual" = "$expected"
