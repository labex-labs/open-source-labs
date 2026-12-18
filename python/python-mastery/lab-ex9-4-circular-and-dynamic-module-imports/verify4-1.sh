#!/bin/bash
set -eu
cd /home/labex/project/structly
python3 - <<'PYTHON'
from tableformat.formatter import TableFormatter, create_formatter
assert not TableFormatter._formats
for name in ('text','html','csv'):
    instance = create_formatter(name)
    assert isinstance(instance,TableFormatter._formats[name])
    if name == 'text':
        assert set(TableFormatter._formats) == {'text'}
PYTHON
