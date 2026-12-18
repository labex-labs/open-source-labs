# Mise en œuvre de l'enregistrement des sous-classes

Dans cette étape, vous allez remplacer la logique de sélection par un dictionnaire de classes de formatage. Examinez le nom du module dans un nouveau processus.

```bash
cd ~/project/structly
python3 -c "from tableformat.formats.text import TextTableFormatter; print(TextTableFormatter.__module__); print(TextTableFormatter.__module__.split('.')[-1])"
```

Le résultat attendu est d'abord `tableformat.formats.text`, puis `text`. Dans `structly/tableformat/formatter.py`, remplacez uniquement la classe `TableFormatter`. Pour l'instant, laissez les trois importations sous cette classe.

```python
class TableFormatter(ABC):
    _formats = {}

    def __init_subclass__(cls):
        super().__init_subclass__()
        name = cls.__module__.split('.')[-1]
        if cls.__module__.startswith(f'{__package__}.formats.'):
            TableFormatter._formats[name] = cls

    @abstractmethod
    def headings(self, headers):
        pass

    @abstractmethod
    def row(self, rowdata):
        pass
```

Python appelle `__init_subclass__` lorsqu'une sous-classe est définie. Utilisez le dernier élément du nom de son module comme clé. La vérification du module exclut les sous-classes temporaires créées par les mixins de ce fichier.

Remplacez la fonction `create_formatter` existante par cette version et enregistrez le fichier.

```python
def create_formatter(name, column_formats=None, upper_headers=False):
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

Examinez les noms enregistrés et testez une ligne.

```bash
python3 -c "from tableformat.formatter import TableFormatter, create_formatter; print(sorted(TableFormatter._formats)); create_formatter('text').row(['IBM', 50, 91.1])"
```

Le résultat attendu est `['csv', 'html', 'text']`, suivi de la ligne du portefeuille. Les trois modules sont toujours chargés au démarrage, car les importations situées sous la classe de base sont encore présentes.
