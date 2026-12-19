# Call a Function or Return a Value in JavaScript

In this step, you will build a helper that accepts either a function or a plain value. Think about the difference between a function that returns `1` and the number `1` itself.

## Handle Both Kinds of Input

In the terminal, create the exercise file `example.js`.

```bash
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
cat > example.js <<'JS'
const callOrReturn = (fn, ...args) =>
  typeof fn === "function" ? fn(...args) : fn;

module.exports = callOrReturn;
JS
```

The rest parameter `...args` collects all arguments after the first one. When `fn` is a regular callable function, spread syntax passes those arguments to it in order. The helper returns the result of that call. Otherwise, the helper returns the original value and ignores any extra arguments. Use ordinary functions here. A class constructor also has type `"function"` but cannot be called this way without `new`.

## Compare the Results

```bash
node - <<'JS'
const callOrReturn = require('./example.js');
console.log(callOrReturn((x) => x + 1, 1));
console.log(callOrReturn(1, 1));
console.log(callOrReturn((a, b) => a - b, 7, 3));
console.log(callOrReturn(false, 1));
JS
```

Look for `2`, `1`, `4` and `false` in order. The first call increments its input. The second simply returns the number. The third checks the order of two arguments. The last shows that a false value is preserved.
