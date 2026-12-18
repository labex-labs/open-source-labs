# Explorando las importaciones circulares

En este paso reproducirás una importación circular y restablecerás el orden funcional. Ejecuta los siguientes comandos dentro de `~/project/structly`. Importa directamente el paquete `tableformat` para probarlo sin depender del paquete externo ni del archivo de datos de cartera.

```bash
cd ~/project/structly
python3 -c "from tableformat import create_formatter; create_formatter('text').row(['IBM', 50, 91.1])"
```

Deberías obtener una fila con `IBM`, `50` y `91.1`. En WebIDE, abre `structly/tableformat/formatter.py`. Mueve estas tres líneas justo debajo de la importación de `abc`. Elimínalas de su ubicación original y guarda el archivo.

```python
from .formats.text import TextTableFormatter
from .formats.csv import CSVTableFormatter
from .formats.html import HTMLTableFormatter
```

Inicia un intérprete nuevo repitiendo la prueba.

```bash
python3 -c "from tableformat import create_formatter; create_formatter('text').row(['IBM', 50, 91.1])"
```

Espera un `ImportError` que mencione `TableFormatter` y un módulo parcialmente inicializado. Python ya tiene un objeto de módulo para `formatter.py`, pero la ejecución aún no ha llegado a la definición de la clase cuando `text.py` intenta importarla.

Vuelve a colocar las tres líneas debajo de la definición completa de la clase `TableFormatter` y antes de `class ColumnFormatMixin`. Guarda el archivo y vuelve a ejecutar el mismo comando. Continúa cuando vuelva a aparecer la fila de acciones.
