# Appeler une fonction ou renvoyer une valeur en JavaScript

Dans cette étape, vous créerez un helper qui accepte soit une fonction, soit une valeur ordinaire. Réfléchissez à la différence entre une fonction qui renvoie `1` et le nombre `1` lui-même.

## Traiter les deux types d’entrée

Dans le terminal, créez le fichier d’exercice `example.js`.

```bash
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
cat > example.js <<'JS'
const callOrReturn = (fn, ...args) =>
  typeof fn === "function" ? fn(...args) : fn;

module.exports = callOrReturn;
JS
```

Le paramètre rest `...args` rassemble tous les arguments après le premier. Lorsque `fn` est une fonction appelable ordinaire, la syntaxe de décomposition transmet ces arguments dans leur ordre. Le helper renvoie le résultat de cet appel. Sinon, il renvoie la valeur d’origine et ignore les arguments supplémentaires. Utilisez ici des fonctions ordinaires. Un constructeur de classe a lui aussi le type `"function"`, mais ne peut pas être appelé ainsi sans `new`.

## Comparer les résultats

```bash
node - <<'JS'
const callOrReturn = require('./example.js');
console.log(callOrReturn((x) => x + 1, 1));
console.log(callOrReturn(1, 1));
console.log(callOrReturn((a, b) => a - b, 7, 3));
console.log(callOrReturn(false, 1));
JS
```

Vérifiez que `2`, `1`, `4` et `false` apparaissent dans cet ordre. Le premier appel augmente son entrée. Le deuxième renvoie simplement le nombre. Le troisième vérifie l’ordre de deux arguments. Le dernier montre qu’une valeur `false` est conservée.
