# Convertir une heure entière au format am ou pm en JavaScript

Dans cette étape, vous formaterez des heures entières avec `am` et `pm`. Minuit doit s’afficher `12am` et midi `12pm`. Réfléchissez au résultat qui doit aussi s’appliquer à `24`.

## Normaliser l’heure

Dans le terminal, créez le fichier d’exercice `example.js`. La fonction attend un entier sûr qui représente un nombre d’heures écoulées depuis minuit.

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

L’opérateur de reste de JavaScript peut produire un résultat négatif pour une entrée négative. Ajouter `24`, puis reprendre le reste, normalise l’heure dans l’intervalle `0` à `23`. L’expression `hour % 12` vaut zéro à minuit et à midi. La valeur de repli `|| 12` affiche douze à ces deux limites.

## Vérifier la limite du jour

```bash
node - <<'JS'
const formatHour = require('./example.js');
for (const n of [-1, 0, 11, 12, 13, 24, 25]) {
  console.log(n, formatHour(n));
}
JS
```

Comparez chaque entrée à son résultat.

```text
-1 11pm
0 12am
11 11am
12 12pm
13 1pm
24 12am
25 1am
```

Une heure avant minuit correspond à `11pm` la veille. L’entrée `25` correspond à une heure après le minuit suivant ; son suffixe est donc `am`. Cette fonction formate uniquement l’heure et ne conserve ni date ni fuseau horaire.
