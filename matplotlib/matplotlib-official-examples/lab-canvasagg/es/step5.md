# Guardar la matriz de numpy como una imagen de Pillow

Pasa la matriz `rgba` a Pillow para crear una imagen y guardarla en un formato compatible. En este ejemplo, la extensión `.bmp` selecciona el formato BMP.

```python
from PIL import Image

im = Image.fromarray(rgba)
im.save("test.bmp")
```
