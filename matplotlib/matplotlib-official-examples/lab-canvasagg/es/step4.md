# Extraer el búfer del renderizador a una matriz de numpy

También puedes leer los píxeles directamente de la memoria, algo útil en un script CGI que no necesita archivos de imagen intermedios. Llama primero a `canvas.draw()` para actualizar el búfer del renderizador. Luego usa NumPy para acceder a los valores de rojo, verde, azul y alfa (RGBA) como una matriz.

```python
import numpy as np

canvas.draw()
rgba = np.asarray(canvas.buffer_rgba())
```
