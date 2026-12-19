#!/bin/bash
set -eu
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
test -f example.js
node - <<'CHECK'
const assert = require('assert').strict;
const fn = require('./example.js');
assert.equal(typeof fn, 'function');
const input = {child: {list:[1,[2,3],null]}};
assert.equal(fn(input),input);
assert.ok([input,input.child,input.child.list,input.child.list[1]].every(Object.isFrozen));
assert.equal(fn(null),null);
assert.equal(fn(4),4);
const circle = {};
circle.self = circle;
assert.equal(fn(circle),circle);
assert.ok(Object.isFrozen(circle));
assert.deepEqual(input.child.list,[1,[2,3],null]);
CHECK
