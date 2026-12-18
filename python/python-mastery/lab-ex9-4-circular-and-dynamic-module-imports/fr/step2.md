# Explorer les importations circulaires

Dans cette étape, vous allez reproduire une importation circulaire, puis rétablir l'ordre qui fonctionne. Exécutez les commandes suivantes dans `~/project/structly`. Importez directement le paquet `tableformat` afin de le tester indépendamment du paquet externe et du fichier de données du portefeuille.

```bash
cd ~/project/structly
python3 -c "from tableformat import create_formatter; create_formatter('text').row(['IBM', 50, 91.1])"
```

Le résultat attendu est une ligne contenant `IBM`, `50` et `91.1`. Dans le WebIDE, ouvrez `structly/tableformat/formatter.py`. Déplacez ces trois lignes juste après l'importation depuis `abc`. Supprimez-les de leur emplacement d'origine, puis enregistrez le fichier.

```python
from .formats.text import TextTableFormatter
from .formats.csv import CSVTableFormatter
from .formats.html import HTMLTableFormatter
```

Lancez un nouvel interpréteur en répétant le test.

```bash
python3 -c "from tableformat import create_formatter; create_formatter('text').row(['IBM', 50, 91.1])"
```

Vous devriez obtenir une `ImportError` mentionnant `TableFormatter` et un module partiellement initialisé. Python a déjà créé un objet module pour `formatter.py`, mais n'a pas encore exécuté la définition de la classe lorsque `text.py` tente de l'importer.

Replacez les trois lignes après la définition complète de la classe `TableFormatter` et avant `class ColumnFormatMixin`. Enregistrez le fichier et exécutez de nouveau la même commande. Continuez lorsque la ligne du portefeuille s'affiche à nouveau.
