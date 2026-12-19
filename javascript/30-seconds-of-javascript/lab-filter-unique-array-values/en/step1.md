# List Repeated Array Values Once in JavaScript

In this step, you will compare the first and last positions of each value and return just the distinct values with a count above one. For `[1, 2, 2, 3, 4, 4, 5]`, which values should remain?

## Find Repeated Values

In the terminal, create `example.js` in the project directory. This file is for the exercise.

```bash
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
cat > example.js <<'JS'
const filterUnique = (arr) => {
  return [...new Set(arr)].filter(
    value => arr.indexOf(value) !== arr.lastIndexOf(value)
  );
};

module.exports = filterUnique;
JS
```

A `Set` gives you one copy of every value in first-appearance order. The spread operator turns it into an array. For each value, compare `indexOf` and `lastIndexOf` in the original array. Different positions mean the value occurs at least twice. This version works for strings and finite numbers. It cannot detect repeated `NaN` values because both searches return `-1`.

## Check the Result

```bash
node - <<'JS'
const filterUnique = require('./example.js');
console.log(filterUnique([1, 2, 2, 3, 4, 4, 5]));
console.log(filterUnique([4, 2, 2, 4, 4]));
console.log(filterUnique([1, 2, 3]));
JS
```

Expect these arrays in order.

```text
[ 2, 4 ]
[ 4, 2 ]
[]
```

The second input has three copies of `4`. It appears once in the output and precedes `2` because it appeared first in the input. The last array has no repeated values. Keep the file for verification.
