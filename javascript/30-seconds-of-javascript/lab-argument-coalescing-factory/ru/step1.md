# Найдите первый аргумент, прошедший проверку JavaScript

На этом шаге создайте функцию, которая пропускает отсутствующие значения, пустые строки и `NaN`. Должна ли она также пропускать `0` или `false`? В этом упражнении оба значения допустимы.

## Создайте функцию на основе предиката

В терминале создайте файл задания `example.js`.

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

Внешняя функция получает предикат и возвращает другую функцию. Замыкание позволяет возвращённой функции обращаться к `validator`. Остаточный параметр собирает аргументы в массив. Метод `find` возвращает первый элемент, для которого предикат выдаёт истинное значение. Если подходящих элементов нет, он возвращает `undefined`.

## Выберите значения, которые нужно пропускать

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

На отдельных строках должны появиться `Waldo`, `0`, `false` и `undefined`. Метод `includes` распознаёт `NaN`. Предикат отклоняет только значения из указанного списка. Если проверять истинность самих аргументов, второе и третье значения результата будут ошибочно отклонены.
