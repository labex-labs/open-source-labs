#!/bin/bash
set -eu
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
test -f example.js
node - <<'CHECK'
const assert = require('assert').strict;
const fn = require('./example.js');
assert.equal(typeof fn, 'function');
const rows = [{id:0,v:1},{id:1},{id:0,v:2}];
assert.deepEqual(fn(rows,(a,b)=>a.id===b.id),[rows[0],rows[2]]);
assert.deepEqual(fn([2,3,4,5],(a,b)=>a%2===b%2),[2,3,4,5]);
assert.deepEqual(fn([1],()=>true),[]);
assert.deepEqual(fn([1,2],()=>false),[]);
CHECK
