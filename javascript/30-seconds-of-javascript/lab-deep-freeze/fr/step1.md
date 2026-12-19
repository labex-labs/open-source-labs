# Figer en profondeur des objets et des tableaux JavaScript imbriqués

Dans cette étape, vous vérifierez si le gel d’un tableau protège aussi un tableau qu’il contient. Un seul appel à `Object.freeze()` ne fige que son argument ; le tableau imbriqué est un objet distinct.

## Parcourir chaque objet imbriqué

Utilisez le terminal pour créer le fichier d’exercice `example.js`. Travaillez avec des objets et des tableaux de données ordinaires dont les valeurs imbriquées sont accessibles par des clés de chaîne énumérables.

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

Le premier test ignore `null` et les valeurs primitives. Le `WeakSet` enregistre chaque objet avant de parcourir ses enfants, ce qui évite qu’une référence circulaire ramène la fonction indéfiniment au même objet. La boucle parcourt les clés de chaîne propres et énumérables renvoyées par `Object.keys()`. Les valeurs imbriquées accessibles par des symboles ou des clés non énumérables ne sont pas couvertes par cet exemple.

## Tester les deux niveaux en mode strict

Exécutez la commande suivante. La première ligne du programme JavaScript active le mode strict. Chaque affectation dispose de son propre gestionnaire d’erreur, ce qui permet au second test de s’exécuter même si la première affectation échoue.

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

Attendez-vous à deux affectations refusées, puis à l’affichage du tableau inchangé.

```text
TypeError
TypeError
[1,[2,3]]
```

Le premier `TypeError` concerne le tableau externe. Le second montre que le tableau imbriqué est lui aussi figé. Sans le mode strict, ces écritures peuvent échouer silencieusement.
