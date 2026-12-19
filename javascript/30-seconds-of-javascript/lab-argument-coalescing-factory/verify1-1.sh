#!/bin/bash
set -eu
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
test -f example.js
node - <<'CHECK'
const assert = require('assert').strict;
const fn = require('./example.js');
assert.equal(typeof fn, 'function');
const choose=fn(v=>v!==null);
assert.equal(typeof choose, 'function');
assert.equal(choose(null,0,1),0);
assert.equal(choose(null,false,true),false);
assert.equal(choose(null),undefined);
assert.equal(fn(x=>x>4)(1,6,9),6);
CHECK
