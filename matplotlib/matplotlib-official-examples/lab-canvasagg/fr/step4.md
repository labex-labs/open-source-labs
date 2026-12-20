# Extraire le tampon du rendu dans un tableau Numpy

Vous pouvez aussi lire les pixels directement en mémoire, ce qui évite de créer un fichier image intermédiaire dans un script CGI. Appelez d’abord `canvas.draw()` pour actualiser le tampon de rendu. Utilisez ensuite NumPy pour lire les valeurs des canaux rouge, vert, bleu et alpha (RGBA) sous forme de tableau.

```python
import numpy as np

canvas.draw()
rgba = np.asarray(canvas.buffer_rgba())
```
