# Conservar una vez los valores repetidos de un array en JavaScript

En este paso, compararás la primera y la última posición de cada valor y devolverás solo los valores distintos cuya frecuencia sea mayor que uno. Para `[1, 2, 2, 3, 4, 4, 5]`, ¿qué valores deberían quedar?

## Encontrar los valores repetidos

En la terminal, crea `example.js` en el directorio del proyecto. Este archivo es para el ejercicio.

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

Un `Set` conserva una sola copia de cada valor y mantiene el orden de su primera aparición. El operador de propagación lo convierte en un array. Para cada valor, compara `indexOf` y `lastIndexOf` en el array original. Si las posiciones son distintas, el valor aparece al menos dos veces. Esta versión funciona con cadenas y números finitos. No detecta valores `NaN` repetidos, porque ambas búsquedas devuelven `-1`.

## Comprobar el resultado

```bash
node - <<'JS'
const filterUnique = require('./example.js');
console.log(filterUnique([1, 2, 2, 3, 4, 4, 5]));
console.log(filterUnique([4, 2, 2, 4, 4]));
console.log(filterUnique([1, 2, 3]));
JS
```

Espera estos arrays, en este orden.

```text
[ 2, 4 ]
[ 4, 2 ]
[]
```

La segunda entrada contiene tres copias de `4`. Aparece una vez en la salida y antes de `2`, porque apareció primero en la entrada. El último array no tiene valores repetidos. Conserva el archivo para la verificación.
