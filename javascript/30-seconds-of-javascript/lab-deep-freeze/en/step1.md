# Deep Freeze Nested JavaScript Objects and Arrays

In this step, you will test whether freezing an array also protects an array inside it. A single call to `Object.freeze()` freezes only its argument. The nested array is a separate object.

## Visit Each Nested Object

Use the terminal to create the exercise file `example.js`. Work with ordinary data objects and arrays whose nested values are stored under enumerable string keys.

```bash
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
cat > example.js <<'JS'
function deepFreeze(value, seen = new WeakSet()) {
  if (value === null || typeof value !== "object" || seen.has(value)) {
    return value;
  }
  seen.add(value);
  for (const key of Object.keys(value)) {
    deepFreeze(value[key], seen);
  }
  return Object.freeze(value);
}

module.exports = deepFreeze;
JS
```

The first check skips `null` and primitive values. The `WeakSet` records each object before visiting its children, so a circular reference cannot send the function back through the same object forever. The loop visits the own enumerable string keys returned by `Object.keys()`. Nested values stored under symbols or non-enumerable keys are outside this example.

## Test Both Levels in Strict Mode

Run the following command. The first line of the JavaScript program enables strict mode. Each assignment has its own error handler so that the second test still runs after the first failure.

```bash
node - <<'JS'
"use strict";
const deepFreeze = require("./example.js");
const val = deepFreeze([1, [2, 3]]);
try { val[0] = 3; } catch (error) { console.log(error.name); }
try { val[1][0] = 4; } catch (error) { console.log(error.name); }
console.log(JSON.stringify(val));
JS
```

Expect two rejected assignments followed by the unchanged array.

```text
TypeError
TypeError
[1,[2,3]]
```

The first `TypeError` concerns the outer array. The second shows that the nested array is frozen too. Without strict mode these writes can fail silently.
