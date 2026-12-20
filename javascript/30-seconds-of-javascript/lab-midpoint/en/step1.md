# Midpoint

Open Terminal/SSH and enter `node` to try the examples.

To find the midpoint of two points, destructure their coordinate pairs into `x1`, `y1`, `x2` and `y2`. Average the two x coordinates and the two y coordinates separately.

```js
const midpoint = ([x1, y1], [x2, y2]) => [(x1 + x2) / 2, (y1 + y2) / 2];
```

Pass the two points as arrays. Each call returns the midpoint as a new coordinate pair.

```js
midpoint([2, 2], [4, 4]); // [3, 3]
midpoint([4, 4], [6, 6]); // [5, 5]
midpoint([1, 3], [2, 4]); // [1.5, 3.5]
```
