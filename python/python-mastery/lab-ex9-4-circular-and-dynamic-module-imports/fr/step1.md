# Comprendre le problème d'importation

Dans cette étape, vous allez suivre les dépendances d'un paquet Python. Dans le WebIDE, ouvrez le terminal et utilisez la racine du projet pour examiner les fichiers. Le dossier `structly` contient le paquet `tableformat`.

```bash
cd ~/project
ls structly/tableformat
cat structly/tableformat/formatter.py
cat structly/tableformat/formats/text.py
```

Dans `formatter.py`, repérez `class TableFormatter(ABC)` ainsi que les trois instructions d'importation situées après cette classe. Les mixins sont définis dans ce même fichier. Dans `formats/text.py`, repérez l'importation de `TableFormatter` depuis le module parent.

```python
from ..formatter import TableFormatter
```

Le formateur texte a besoin que la classe de base existe lorsque Python définit la sous-classe. Que se passe-t-il si le module parent tente de charger le formateur texte avant d'avoir défini cette classe ?
