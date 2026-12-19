# Find the First Argument That Passes a JavaScript Test

In this step, you will create a function that skips missing values, empty strings and `NaN`. Should it also skip `0` or `false`? In this exercise both are valid.

## Build a Function from a Predicate

Use the terminal to create the exercise file `example.js`.

```bash
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
cat > example.js <<'JS'
const coalesceFactory =
  (validator) =>
  (...args) =>
    args.find(validator);

module.exports = coalesceFactory;
JS
```

The outer function receives the predicate and returns another function. The returned function retains access to `validator` through a closure. Its rest parameter collects the arguments into an array. The method `find` returns the first element for which the predicate gives a truthy result. If none match, it returns `undefined`.

## Choose the Values to Skip

```bash
node - <<'JS'
const coalesceFactory = require('./example.js');
const customCoalesce = coalesceFactory(
  (v) => ![null, undefined, "", NaN].includes(v)
);
console.log(customCoalesce(undefined, null, NaN, "", "Waldo"));
console.log(customCoalesce(null, 0, 7));
console.log(customCoalesce("", false, true));
console.log(customCoalesce(null, NaN));
JS
```

Expect `Waldo`, `0`, `false` and `undefined` on separate lines. The method `includes` can recognize `NaN`. The predicate rejects only values in the specified list. Testing the truthiness of the argument itself would incorrectly reject the second and third results.
