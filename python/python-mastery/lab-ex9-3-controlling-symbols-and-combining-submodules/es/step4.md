# División de módulos para una mejor organización del código

En este paso convertirás el módulo de formato en un paquete y mantendrás estable la ruta de importación que usan sus consumidores. La reorganización conservará el acceso público, aunque `TableFormatter` pase a estar en un archivo interno distinto.

A medida que crecen los proyectos de Python, un único archivo de módulo puede volverse grande y reunir varios componentes relacionados pero distintos. En ese caso, conviene dividirlo en un paquete con submódulos. Así el código queda más organizado, es más fácil de mantener y puede ampliarse mejor.

## Entender la estructura actual

El módulo `tableformat.py` es un ejemplo de módulo extenso. Contiene varias clases de formateador, cada una responsable de presentar los datos de una forma distinta:

- `TableFormatter` (clase base): define la estructura básica y los métodos que las demás clases heredarán e implementarán.
- `TextTableFormatter`: da formato a los datos como texto plano.
- `CSVTableFormatter`: da formato a los datos CSV (valores separados por comas).
- `HTMLTableFormatter`: da formato a los datos HTML (lenguaje de marcado de hipertexto).

Reorganizaremos este módulo en un paquete con archivos separados para cada tipo de formateador. Así el código será más modular y fácil de gestionar.

## Paso 1: Inspeccionar el módulo

Usa un proceso nuevo de Python para cada prueba, de modo que no se reutilicen módulos importados anteriormente.

```bash
cd ~/project/structly
ls tableformat.py
```

## Paso 2: Crear la nueva estructura del paquete

Ahora crea una estructura nueva de directorios: el directorio `tableformat` y, dentro, el subdirectorio `formats`.

```bash
mkdir -p tableformat/formats
```

El comando `mkdir` crea directorios. La opción `-p` significa que también se crearán los directorios padre necesarios si aún no existen. Así, primero se creará `tableformat` si hace falta y luego `formats` dentro de él.

## Paso 3: Mover y cambiar el nombre del archivo original

A continuación, mueve el archivo original `tableformat.py` a la nueva estructura y cámbiale el nombre a `formatter.py`.

```bash
mv tableformat.py tableformat/formatter.py
```

El comando `mv` mueve o cambia el nombre de archivos. Aquí mueve `tableformat.py` al directorio `tableformat` y lo renombra como `formatter.py`.

## Paso 4: Dividir el código en archivos separados

Ahora crearás un archivo para cada formateador y moverás a él el código correspondiente.

### 1. Crear el archivo del formateador base

Abre `tableformat/formatter.py`, el archivo que acabas de mover. Reemplaza todo su contenido por esta implementación compacta para el ejercicio. Cubre los tres formatos sencillos de la prueba y omite los argumentos opcionales de formato originales.

```python
# Base TableFormatter class and utility functions

__all__ = ['TableFormatter', 'print_table', 'create_formatter']

class TableFormatter:
    def headings(self, headers):
        '''
        Emit table headings.
        '''
        raise NotImplementedError()

    def row(self, rowdata):
        '''
        Emit a single row of table data.
        '''
        raise NotImplementedError()

def print_table(objects, columns, formatter):
    '''
    Make a nicely formatted table from a list of objects and attribute names.
    '''
    formatter.headings(columns)
    for obj in objects:
        rowdata = [getattr(obj, name) for name in columns]
        formatter.row(rowdata)

def create_formatter(fmt):
    '''
    Create an appropriate formatter given an output format name.
    '''
    if fmt == 'text':
        from .formats.text import TextTableFormatter
        return TextTableFormatter()
    elif fmt == 'csv':
        from .formats.csv import CSVTableFormatter
        return CSVTableFormatter()
    elif fmt == 'html':
        from .formats.html import HTMLTableFormatter
        return HTMLTableFormatter()
    else:
        raise ValueError(f'Unknown format {fmt}')
```

La variable `__all__` especifica qué símbolos se importan al usar `from module import *`. Aquí indica que solo se exportan `TableFormatter`, `print_table` y `create_formatter`.

La clase `TableFormatter` es la clase base de los demás formateadores. Define `headings` y `row`, métodos que implementarán sus subclases.

La función `print_table` recibe una lista de objetos, una lista de nombres de columnas y un objeto formateador, e imprime los datos con ese formato.

La función `create_formatter` es una fábrica: recibe el nombre de un formato y devuelve el objeto de formateador correspondiente.

Guarda el archivo y sal del editor.

### 2. Crear el formateador de texto

```bash
touch tableformat/formats/text.py
```

Agrega únicamente la clase `TextTableFormatter` a este archivo.

```python
# Text formatter implementation

__all__ = ['TextTableFormatter']

from ..formatter import TableFormatter

class TextTableFormatter(TableFormatter):
    '''
    Emit a table in plain-text format
    '''
    def headings(self, headers):
        print(' '.join('%10s' % h for h in headers))
        print(('-'*10 + ' ')*len(headers))

    def row(self, rowdata):
        print(' '.join('%10s' % d for d in rowdata))
```

La variable `__all__` indica que `from module import *` solo debe importar `TextTableFormatter`. La instrucción `from ..formatter import TableFormatter` importa la clase base desde el archivo `formatter.py` del directorio superior. `TextTableFormatter` hereda de `TableFormatter` e implementa `headings` y `row` para mostrar los datos como texto plano.

Guarda el archivo y sal del editor.

### 3. Crear el formateador CSV

```bash
touch tableformat/formats/csv.py
```

Agrega únicamente la clase `CSVTableFormatter` a este archivo.

```python
# CSV formatter implementation

__all__ = ['CSVTableFormatter']

from ..formatter import TableFormatter

class CSVTableFormatter(TableFormatter):
    '''
    Output data in CSV format.
    '''
    def headings(self, headers):
        print(','.join(headers))

    def row(self, rowdata):
        print(','.join(str(d) for d in rowdata))
```

Como en el paso anterior, se define `__all__`, se importa `TableFormatter` y se implementan `headings` y `row` para generar el formato CSV.

Guarda el archivo y sal del editor.

### 4. Crear el formateador HTML

```bash
touch tableformat/formats/html.py
```

Agrega únicamente la clase `HTMLTableFormatter` a este archivo.

```python
# HTML formatter implementation

__all__ = ['HTMLTableFormatter']

from ..formatter import TableFormatter

class HTMLTableFormatter(TableFormatter):
    '''
    Output data in HTML format.
    '''
    def headings(self, headers):
        print('<tr>', end='')
        for h in headers:
            print(f'<th>{h}</th>', end='')
        print('</tr>')

    def row(self, rowdata):
        print('<tr>', end='')
        for d in rowdata:
            print(f'<td>{d}</td>', end='')
        print('</tr>')
```

De nuevo, `__all__` controla la importación con comodín. La clase hereda de `TableFormatter` e implementa `headings` y `row` para generar HTML.

Guarda el archivo y sal del editor.

## Paso 5: Crear los archivos de inicialización del paquete

En Python, los archivos `__init__.py` marcan los directorios como paquetes. Debes crear uno en `tableformat` y otro en `formats`. El archivo `__init__.py` de `tableformat` definirá qué funciones quedan expuestas en el nivel del paquete.

### 1. Crear el inicializador del paquete `tableformat`

```bash
touch tableformat/__init__.py
```

Agrega este contenido al archivo.

```python
# Re-export the original symbols from tableformat.py
from .formatter import create_formatter, print_table

__all__ = ['create_formatter', 'print_table']
```

Estas declaraciones exportan `create_formatter` y `print_table` en el nivel del paquete. Las clases concretas permanecen en sus propios módulos.

Guarda el archivo y sal del editor.

### 2. Crear el inicializador del paquete `formats`

```bash
touch tableformat/formats/__init__.py
```

Puedes dejar vacío este archivo o agregar una cadena de documentación sencilla.

```python
'''
Format implementations for different output formats.
'''
```

La cadena de documentación describe brevemente el propósito del paquete `formats`.

Guarda el archivo y sal del editor.

## Paso 6: Probar la nueva estructura

Crea una prueba sencilla para comprobar que los cambios funcionan correctamente.

```bash
cd ~/project
touch test_tableformat.py
```

Agrega este contenido a `test_tableformat.py`.

```python
# Test the tableformat package restructuring

from structly import *

# Create formatters of each type
text_fmt = create_formatter('text')
csv_fmt = create_formatter('csv')
html_fmt = create_formatter('html')

# Define some test data
class TestData:
    def __init__(self, name, value):
        self.name = name
        self.value = value

# Create a list of test objects
data = [
    TestData('apple', 10),
    TestData('banana', 20),
    TestData('cherry', 30)
]

# Test text formatter
print("\nText Format:")
print_table(data, ['name', 'value'], text_fmt)

# Test CSV formatter
print("\nCSV Format:")
print_table(data, ['name', 'value'], csv_fmt)

# Test HTML formatter
print("\nHTML Format:")
print_table(data, ['name', 'value'], html_fmt)
```

Este código importa las funciones necesarias del paquete `structly`, crea cada tipo de formateador, define datos de prueba y muestra esos datos en formato de texto, CSV y HTML.

Guarda el archivo y sal del editor. Ahora ejecuta la prueba.

```bash
python3 test_tableformat.py
```

Deberías ver los mismos datos en los tres formatos. Si la salida coincide con lo esperado, la reorganización funcionó. Estos ejemplos usan valores fijos. Para texto arbitrario, utiliza un escritor CSV que gestione las comillas y escapa los valores antes de mostrarlos en HTML.
