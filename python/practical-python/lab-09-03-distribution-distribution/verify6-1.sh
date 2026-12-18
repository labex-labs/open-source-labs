#!/bin/bash
set -eu
cd /home/labex/project/porty-app
for item in setup.py MANIFEST.in porty/__init__.py porty/stock.py; do
    test -f "$item"
done
