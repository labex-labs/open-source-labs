#!/bin/bash
set -eu
cd /home/labex/project
porty-env/bin/python -c "from importlib.metadata import version; assert version('porty') == '0.0.1'"
