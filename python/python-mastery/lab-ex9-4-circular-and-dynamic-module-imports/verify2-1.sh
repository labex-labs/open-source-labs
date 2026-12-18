#!/bin/bash
set -eu
cd /home/labex/project/structly
python3 - <<'PYTHON'
from tableformat import create_formatter
assert type(create_formatter('text')).__name__ == 'TextTableFormatter'
PYTHON
