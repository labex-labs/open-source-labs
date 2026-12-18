#!/bin/bash
set -eu
cd /home/labex/project
test -f structly/__init__.py
python3 -c "from structly.structure import Structure; from structly.reader import read_csv_as_instances; from structly.tableformat import create_formatter, print_table"
