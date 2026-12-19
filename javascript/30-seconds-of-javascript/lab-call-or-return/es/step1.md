# Llamar a una función o devolver un valor en JavaScript

En este paso, crearás una función auxiliar que acepta una función o un valor simple. Piensa en la diferencia entre una función que devuelve `1` y el número `1` en sí.

## Gestionar ambos tipos de entrada

En la terminal, crea el archivo del ejercicio `example.js`.

```bash
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
cat > example.js <<'JS'
const callOrReturn = (fn, ...args) =>
  typeof fn === "function" ? fn(...args) : fn;

module.exports = callOrReturn;
JS
```

El parámetro rest `...args` reúne todos los argumentos que siguen al primero. Si `fn` es una función invocable normal, la sintaxis de propagación pasa esos argumentos en orden. La función auxiliar devuelve el resultado de esa llamada. En caso contrario, devuelve el valor original e ignora los argumentos adicionales. Usa funciones normales aquí. Un constructor de clase también tiene el tipo `"function"`, pero no se puede llamar de esta manera sin `new`.

## Comparar los resultados

```bash
node - <<'JS'
const callOrReturn = require('./example.js');
console.log(callOrReturn((x) => x + 1, 1));
console.log(callOrReturn(1, 1));
console.log(callOrReturn((a, b) => a - b, 7, 3));
console.log(callOrReturn(false, 1));
JS
```

Busca `2`, `1`, `4` y `false`, en ese orden. La primera llamada incrementa su entrada. La segunda devuelve directamente el número. La tercera comprueba el orden de dos argumentos. La última muestra que se conserva un valor `false`.
