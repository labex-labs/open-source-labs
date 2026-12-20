# Speichere das Numpy-Array als Pillow-Bild

Übergib das Array `rgba` an Pillow, um ein Bild zu erstellen. Du kannst es in einem von Pillow unterstützten Format speichern. Hier legt die Dateiendung `.bmp` das BMP-Format fest.

```python
from PIL import Image

im = Image.fromarray(rgba)
im.save("test.bmp")
```
