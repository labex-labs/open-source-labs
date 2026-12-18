# Exportar todo desde el paquete

En este paso especificarás qué nombres ofrece una importación con comodín de `structly`.

En Python, organizar los paquetes es importante para gestionar el código eficazmente. Ahora definiremos qué símbolos se exportan en el nivel del paquete. Exportar un símbolo significa poner determinadas funciones, clases o variables a disposición de otras partes del código o de quienes usen el paquete.

## Agregar `__all__` al paquete

Al trabajar con paquetes de Python, quizá quieras controlar qué símbolos quedan disponibles cuando alguien usa la instrucción `from structly import *`. Para ello sirve la lista `__all__` del archivo `__init__.py` del paquete. Esta lista `__all__` permite definir con precisión los símbolos que estarán disponibles mediante esa importación. La declaración `__all__` también deja clara la interfaz del paquete, incluida la instrucción `from structly import *`.

Primero, crea o actualiza el archivo `__init__.py`. Usaremos `touch` para crearlo si todavía no existe.

```bash
touch ~/project/structly/__init__.py
```

Abre `__init__.py` y agrega una lista `__all__` con todos los símbolos que quieras exportar. Los nombres se agrupan según su módulo de origen: `structure`, `reader` y `tableformat`.

```python
# structly/__init__.py

from .structure import *
from .reader import *
from .tableformat import *

# Define what symbols are exported when using "from structly import *"
__all__ = ['Structure',  # from structure
           'read_csv_as_instances', 'read_csv_as_dicts',  # from reader
           'create_formatter', 'print_table']  # from tableformat
```

Después de agregar el código, guarda el archivo y sal del editor.

## Entender `import *`

En la mayoría del código Python no se recomienda el patrón `from module import *`, también llamado `import *`. Hay varios motivos:

- Puede llenar el espacio de nombres con símbolos inesperados, lo que puede causar conflictos de nombres.
- No queda claro de qué módulo procede cada símbolo, y eso dificulta comprender y mantener el código.
- Puede provocar problemas de ocultación de nombres: una variable o función local con el mismo nombre que otra importada puede producir un comportamiento inesperado.

Sin embargo, hay casos concretos en los que `import *` puede ser adecuado:

- En paquetes pensados para usarse como una unidad coherente, puede facilitar el acceso a todos sus símbolos necesarios.
- Si el paquete define una interfaz clara mediante `__all__`, esta lista controla los símbolos exportados y hace más seguro el uso de `import *`.
- En entornos interactivos como una REPL de Python, puede resultar práctico importar todos los nombres a la vez.

## Probar `import *`

Para comprobar que podemos importar todos los símbolos a la vez, crea otro archivo de prueba con `touch`.

```bash
touch ~/project/test_import_all.py
```

Abre `test_import_all.py` y agrega este contenido. Importa todos los símbolos del paquete `structly` y comprueba que algunos nombres importantes estén disponibles.

```python
# Test importing everything at once

from structly import *

# Try using the imported symbols
print(f"Structure symbol is available: {Structure is not None}")
print(f"read_csv_as_instances symbol is available: {read_csv_as_instances is not None}")
print(f"create_formatter symbol is available: {create_formatter is not None}")
print(f"print_table symbol is available: {print_table is not None}")

print("All symbols successfully imported!")
```

Guarda el archivo y sal del editor. Ahora ejecuta la prueba: navega al directorio del proyecto con `cd` y ejecuta el script de Python.

```bash
cd ~/project
python3 test_import_all.py
```

Si todo está configurado correctamente, verás una confirmación de que se importaron todos los símbolos.
