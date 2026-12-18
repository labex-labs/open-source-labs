#!/bin/bash
set -eu
cd /home/labex/project/porty-app
grep -Fx 'include *.csv' MANIFEST.in
