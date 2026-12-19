# Convert an Integer Hour to AM or PM in JavaScript

In this step, you will format whole hours using `am` and `pm`. Midnight should read `12am` and noon should read `12pm`. Think about which of those results should also apply to `24`.

## Normalize the Hour

In the terminal, create the exercise file `example.js`. The function expects a safe integer representing a number of hours from midnight.

```bash
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
cat > example.js <<'JS'
const getMeridiemSuffixOfInteger = (num) => {
  const hour = ((num % 24) + 24) % 24;
  const suffix = hour < 12 ? "am" : "pm";
  return (hour % 12 || 12) + suffix;
};

module.exports = getMeridiemSuffixOfInteger;
JS
```

JavaScript's remainder operator can give a negative result for negative inputs. Adding `24` and taking the remainder again puts the hour in the range `0` through `23`. The expression `hour % 12` gives zero at midnight and noon. The fallback `|| 12` displays twelve at both boundaries.

## Check the Day Boundary

```bash
node - <<'JS'
const formatHour = require('./example.js');
for (const n of [-1, 0, 11, 12, 13, 24, 25]) {
  console.log(n, formatHour(n));
}
JS
```

Compare each input with its result.

```text
-1 11pm
0 12am
11 11am
12 12pm
13 1pm
24 12am
25 1am
```

An hour before midnight is `11pm` on the previous day. The input `25` is one hour after the next midnight, so its suffix is `am`. This function formats the hour alone and does not retain a date or time zone.
