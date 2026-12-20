# Extrahiere den Renderer-Puffer in ein Numpy-Array

Du kannst die gerenderten Pixel auch direkt aus dem Speicher lesen. So benötigt ein CGI-Skript keine temporäre Bilddatei. Aktualisiere zuerst mit `canvas.draw()` den Puffer des Renderers. Lies dann die Werte für Rot, Grün, Blau und Alpha (RGBA) mit NumPy als Array aus.

```python
import numpy as np

canvas.draw()
rgba = np.asarray(canvas.buffer_rgba())
```
