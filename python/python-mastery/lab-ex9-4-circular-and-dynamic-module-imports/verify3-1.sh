#!/bin/bash
set -eu
cd /home/labex/project/structly
python3 - <<'PYTHON'
from tableformat.formatter import TableFormatter, create_formatter
assert set(TableFormatter._formats) == {'text','csv','html'}
assert isinstance(create_formatter('text'),TableFormatter._formats['text'])
PYTHON
