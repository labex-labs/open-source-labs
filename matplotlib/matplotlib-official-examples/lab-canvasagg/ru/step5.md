# Сохранить массив numpy в изображение Pillow

Передайте массив `rgba` в Pillow, чтобы создать изображение. Его можно сохранить в любом поддерживаемом Pillow формате. В этом примере расширение `.bmp` задаёт формат BMP.

```python
from PIL import Image

im = Image.fromarray(rgba)
im.save("test.bmp")
```
