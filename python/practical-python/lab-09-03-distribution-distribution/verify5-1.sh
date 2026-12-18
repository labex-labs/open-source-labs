#!/bin/bash
set -eu
cd /home/labex/project
porty-env/bin/python - <<'PYTHON'
from pathlib import Path
import porty.stock
assert Path(porty.stock.__file__).resolve().is_relative_to(Path('porty-env').resolve())
PYTHON
