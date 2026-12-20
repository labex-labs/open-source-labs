# Salvar o Array Numpy em uma Imagem Pillow

Passe o array `rgba` ao Pillow para criar uma imagem. Você pode salvá-la em um dos formatos compatíveis com o Pillow. Neste exemplo, a extensão `.bmp` seleciona o formato BMP.

```python
from PIL import Image

im = Image.fromarray(rgba)
im.save("test.bmp")
```
