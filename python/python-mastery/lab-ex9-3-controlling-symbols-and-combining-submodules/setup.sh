#!/bin/bash
set -eu
cd /home/labex/project
mkdir -p structly
unzip -qn structly.zip -d structly
test -f structly/reader.py
