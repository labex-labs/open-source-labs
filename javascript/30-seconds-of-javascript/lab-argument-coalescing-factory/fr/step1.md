# Trouver le premier argument accepté par un prédicat JavaScript

Dans cette étape, vous créerez une fonction qui ignore les valeurs manquantes, les chaînes vides et `NaN`. Doit-elle aussi ignorer `0` ou `false` ? Dans cet exercice, ces deux valeurs sont valides.

## Créer une fonction à partir d’un prédicat

Dans le terminal, créez le fichier d’exercice `example.js`.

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

La fonction extérieure reçoit le prédicat et renvoie une autre fonction. La fonction renvoyée conserve l’accès à `validator` grâce à une fermeture. Son paramètre rest rassemble les arguments dans un tableau. La méthode `find` renvoie le premier élément accepté par le prédicat. Si aucun élément ne correspond, elle renvoie `undefined`.

## Choisir les valeurs à ignorer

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

Les résultats `Waldo`, `0`, `false` et `undefined` doivent s’afficher chacun sur une ligne. La méthode `includes` reconnaît `NaN`. Le prédicat rejette uniquement les valeurs de la liste indiquée. Tester directement la valeur de vérité de chaque argument rejetterait à tort les deuxième et troisième résultats.
