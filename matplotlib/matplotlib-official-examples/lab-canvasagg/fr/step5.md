# Enregistrer le tableau Numpy sous forme d'image Pillow

Passez le tableau `rgba` à Pillow pour créer une image et l’enregistrer dans un format pris en charge. Ici, l’extension `.bmp` sélectionne le format BMP.

```python
from PIL import Image

im = Image.fromarray(rgba)
im.save("test.bmp")
```
