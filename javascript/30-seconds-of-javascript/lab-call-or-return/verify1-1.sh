#!/bin/bash
set -eu
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
test -f example.js
node - <<'CHECK'
const assert = require('assert').strict;
const fn = require('./example.js');
assert.equal(typeof fn, 'function');
assert.equal(fn(x=>x+1,1),2);
assert.equal(fn((a,b)=>a-b,7,3),4);
assert.equal(fn(false,1),false);
assert.equal(fn(1,1),1);
const obj = {};
assert.equal(fn(obj),obj);
CHECK
