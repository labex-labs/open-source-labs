# numpy 配列を Pillow 画像に保存する

配列 `rgba` を Pillow に渡して画像を作成します。Pillow が対応する形式で保存できます。ここでは拡張子 `.bmp` を指定して BMP 形式で保存します。

```python
from PIL import Image

im = Image.fromarray(rgba)
im.save("test.bmp")
```
