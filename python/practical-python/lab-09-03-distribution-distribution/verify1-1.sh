#!/bin/bash
set -eu
cd /home/labex/project/porty-app
test -f porty/__init__.py
grep -q 'import setuptools' setup.py
