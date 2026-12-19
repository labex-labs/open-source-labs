# Convertir una hora entera a am o pm en JavaScript

En este paso, darás formato a horas enteras usando `am` y `pm`. La medianoche debería mostrarse como `12am` y el mediodía como `12pm`. Piensa cuál de esos resultados también debería aplicarse a `24`.

## Normalizar la hora

En la terminal, crea el archivo del ejercicio `example.js`. La función espera un entero seguro que representa una cantidad de horas transcurridas desde la medianoche.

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

El operador resto de JavaScript puede producir un resultado negativo para entradas negativas. Al sumar `24` y volver a calcular el resto, la hora queda entre `0` y `23`. La expresión `hour % 12` da cero a medianoche y al mediodía. El valor alternativo de `|| 12` muestra doce en ambos límites.

## Comprobar el límite del día

```bash
node - <<'JS'
const formatHour = require('./example.js');
for (const n of [-1, 0, 11, 12, 13, 24, 25]) {
  console.log(n, formatHour(n));
}
JS
```

Compara cada entrada con su resultado.

```text
-1 11pm
0 12am
11 11am
12 12pm
13 1pm
24 12am
25 1am
```

Una hora antes de la medianoche es `11pm` del día anterior. La entrada `25` es una hora después de la medianoche siguiente, por lo que su sufijo es `am`. Esta función solo da formato a la hora; no conserva una fecha ni una zona horaria.
