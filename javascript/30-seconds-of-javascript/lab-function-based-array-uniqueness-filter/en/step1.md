# Keep All Array Items with a Matching Peer in JavaScript

In this step, you will keep objects whose `id` appears more than once. Two objects can share an ID and still have different values. You need both records.

## Compare Different Positions

In the terminal, save the helper in the exercise file `example.js`.

```bash
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
cat > example.js <<'JS'
const filterUniqueBy = (arr, fn) =>
  arr.filter((v, i) =>
    arr.some((x, j) => i !== j && fn(v, x, i, j))
  );

module.exports = filterUniqueBy;
JS
```

For each item, `some` looks for at least one match. The condition `i !== j` prevents an item from matching itself. The callback receives the two values followed by their indexes. The outer `filter` keeps each item that has a match.

## Match by ID

```bash
node - <<'JS'
const filterUniqueBy = require('./example.js');
const rows = [
  { id: 0, value: 'a' },
  { id: 1, value: 'b' },
  { id: 2, value: 'c' },
  { id: 3, value: 'd' },
  { id: 0, value: 'e' }
];
const byId = (a, b) => a.id === b.id;
console.log(filterUniqueBy(rows, byId));
console.log(filterUniqueBy(rows.slice(0, 4), byId));
JS
```

Look for both records with ID `0`, in their original order. The shorter input excludes the last object, so each remaining ID occurs once.

```text
[ { id: 0, value: 'a' }, { id: 0, value: 'e' } ]
[]
```

The function keeps every matching record. It does not collapse a matching group to one object. For a large input, repeated searches can require a quadratic number of comparisons.
