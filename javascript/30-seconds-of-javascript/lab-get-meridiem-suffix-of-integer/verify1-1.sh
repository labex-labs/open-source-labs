#!/bin/bash
set -eu
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
test -f example.js
node - <<'CHECK'
const assert = require('assert').strict;
const fn = require('./example.js');
assert.equal(typeof fn, 'function');
for (const [n,v] of [[-1,'11pm'],[0,'12am'],[11,'11am'],[12,'12pm'],[13,'1pm'],[24,'12am'],[25,'1am']]) assert.equal(fn(n),v);
CHECK
