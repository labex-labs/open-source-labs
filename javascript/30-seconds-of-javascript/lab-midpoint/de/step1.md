# Mittelpunkt

Öffnen Sie das Terminal oder eine SSH-Sitzung und geben Sie `node` ein, um die Beispiele auszuprobieren.

Zerlegen Sie die beiden Koordinatenpaare in `x1`, `y1`, `x2` und `y2`. Berechnen Sie jeweils den Mittelwert der beiden x-Koordinaten und der beiden y-Koordinaten. So erhalten Sie den Mittelpunkt.

```js
const midpoint = ([x1, y1], [x2, y2]) => [(x1 + x2) / 2, (y1 + y2) / 2];
```

Übergeben Sie jeden Punkt als Array. Jeder Aufruf gibt die Koordinaten des Mittelpunkts als neues Array zurück.

```js
midpoint([2, 2], [4, 4]); // [3, 3]
midpoint([4, 4], [6, 6]); // [5, 5]
midpoint([1, 3], [2, 4]); // [1.5, 3.5]
```
