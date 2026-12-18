# Utilisation des importations dynamiques

Dans cette étape, vous allez charger un module de formatage uniquement lorsqu'il est demandé. Supprimez les trois importations situées sous `TableFormatter` dans `structly/tableformat/formatter.py`. Conservez le registre et les mixins. Enregistrez le fichier et faites un test avant de modifier la fonction de fabrique.

```bash
cd ~/project/structly
python3 -c "from tableformat import create_formatter; create_formatter('text')"
```

Le résultat attendu est `RuntimeError: Unknown format text`. Le registre est vide, car aucune sous-classe de formateur n'a encore été créée. Remplacez `create_formatter` par cette fonction.

```python
def create_formatter(name, column_formats=None, upper_headers=False):
    if name not in ('text', 'csv', 'html'):
        raise ValueError('Unknown format %s' % name)
    if name not in TableFormatter._formats:
        __import__(f'{__package__}.formats.{name}')

    formatter_cls = TableFormatter._formats.get(name)
    if not formatter_cls:
        raise RuntimeError('Unknown format %s' % name)

    if column_formats:
        class formatter_cls(ColumnFormatMixin, formatter_cls):
            formats = column_formats

    if upper_headers:
        class formatter_cls(UpperHeadersMixin, formatter_cls):
            pass

    return formatter_cls()
```

La première vérification limite les noms de modules autorisés. Si un nom pris en charge manque dans le registre, `__import__` charge le module correspondant et la définition de sa classe déclenche son enregistrement. Enregistrez le fichier et vérifiez les clés dans un nouveau processus.

```bash
python3 -c "from tableformat.formatter import TableFormatter, create_formatter; print(sorted(TableFormatter._formats)); create_formatter('text').row(['IBM', 50, 91.1]); print(sorted(TableFormatter._formats))"
```

Le résultat attendu est `[]` avant l'appel, la ligne du portefeuille, puis `['text']`. Si la première liste contient déjà des noms, recherchez des importations restantes. Exécutez la commande dans un nouveau processus : vider le registre à lui seul ne recharge pas les modules déjà mis en cache dans `sys.modules`.
