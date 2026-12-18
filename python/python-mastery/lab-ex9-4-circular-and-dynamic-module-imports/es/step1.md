# Comprendiendo el problema de importación

En este paso seguirás las dependencias de un paquete de Python. En WebIDE, abre la terminal y usa la raíz del proyecto para inspeccionar los archivos. La carpeta `structly` contiene el paquete `tableformat`.

```bash
cd ~/project
ls structly/tableformat
cat structly/tableformat/formatter.py
cat structly/tableformat/formats/text.py
```

En `formatter.py`, localiza `class TableFormatter(ABC)` y las tres importaciones situadas debajo de esa clase. Los mixins están definidos en este mismo archivo. En `formats/text.py`, busca la importación de `TableFormatter` desde el módulo superior.

```python
from ..formatter import TableFormatter
```

El formateador de texto necesita que la clase base ya exista cuando Python define la subclase. ¿Qué ocurre si el módulo superior intenta cargar el formateador de texto antes de definir esa clase?
