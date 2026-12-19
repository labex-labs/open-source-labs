# Encontrar el primer argumento que cumple una condición en JavaScript

En este paso, crearás una función que omite los valores ausentes, las cadenas vacías y `NaN`. ¿También debería omitir `0` o `false`? En este ejercicio, ambos son válidos.

## Crear una función a partir de un predicado

Usa la terminal para crear el archivo del ejercicio `example.js`.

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

La función externa recibe el predicado y devuelve otra función. La función devuelta conserva el acceso a `validator` mediante una clausura. Su parámetro rest reúne los argumentos en un array. El método `find` devuelve el primer elemento para el que el predicado produce un resultado verdadero. Si ninguno coincide, devuelve `undefined`.

## Elegir los valores que se omiten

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

Espera `Waldo`, `0`, `false` y `undefined`, cada uno en una línea. El método `includes` puede reconocer `NaN`. El predicado rechaza únicamente los valores de la lista indicada. Comprobar la veracidad del argumento en sí descartaría por error el segundo y el tercer resultado.
