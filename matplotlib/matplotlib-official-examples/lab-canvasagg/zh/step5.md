# 将 NumPy 数组保存为 Pillow 图像

将 `rgba` 数组传给 Pillow 来创建图像。可以选择 Pillow 支持的格式保存图像。这里的 `.bmp` 扩展名表示使用 BMP 格式。

```python
from PIL import Image

im = Image.fromarray(rgba)
im.save("test.bmp")
```
