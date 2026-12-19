# Congelar en profundidad objetos y arrays anidados de JavaScript

En este paso comprobarás si congelar un array también protege a otro array contenido en él. Una llamada a `Object.freeze()` solo congela el argumento que recibe. El array anidado es un objeto independiente.

## Recorrer cada objeto anidado

Usa la terminal para crear el archivo del ejercicio `example.js`. Trabaja con objetos de datos y arrays normales cuyos valores anidados se encuentren bajo claves de cadena enumerables.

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

La primera comprobación omite `null` y los valores primitivos. `WeakSet` registra cada objeto antes de recorrer sus elementos secundarios, por lo que una referencia circular no puede hacer que la función vuelva a recorrer indefinidamente el mismo objeto. El bucle visita las claves de cadena propias y enumerables que devuelve `Object.keys()`. Los valores anidados bajo símbolos o claves no enumerables quedan fuera de este ejemplo.

## Probar ambos niveles en modo estricto

Ejecuta el siguiente comando. La primera línea del programa JavaScript activa el modo estricto. Cada asignación tiene su propio controlador de errores, de modo que la segunda prueba se ejecuta aunque falle la primera.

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

Se esperan dos asignaciones rechazadas y, después, el array sin cambios.

```text
TypeError
TypeError
[1,[2,3]]
```

El primer `TypeError` corresponde al array exterior. El segundo indica que el array anidado también está congelado. Sin el modo estricto, estas escrituras pueden fallar sin mostrar ningún error.
