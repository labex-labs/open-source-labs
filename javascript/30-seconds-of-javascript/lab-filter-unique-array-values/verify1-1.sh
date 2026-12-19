#!/bin/bash
set -eu
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
test -f example.js
node - <<'CHECK'
const assert = require('assert').strict;
const fn = require('./example.js');
assert.equal(typeof fn, 'function');
assert.deepEqual(fn([1,2,2,3,4,4,5]), [2,4]);
assert.deepEqual(fn([4,2,2,4,4]), [4,2]);
assert.deepEqual(fn(['b','a','b']), ['b']);
assert.deepEqual(fn([1,2,3]), []);
assert.deepEqual(fn([]), []);
CHECK
