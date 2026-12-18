#!/bin/bash
set -eu
cd /home/labex/project/porty-app
python3 - <<'PYTHON'
import tarfile
with tarfile.open('dist/porty-0.0.1.tar.gz') as archive:
    for item in ('portfolio.csv','prices.csv','porty/stock.py','setup.py'):
        assert archive.getmember('porty-0.0.1/'+item).isfile()
PYTHON
