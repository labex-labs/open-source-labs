# NumPy 배열을 Pillow 이미지로 저장

`rgba` 배열을 Pillow에 전달해 이미지를 만듭니다. Pillow가 지원하는 형식으로 저장할 수 있습니다. 여기서는 `.bmp` 확장자로 BMP 형식을 지정합니다.

```python
from PIL import Image

im = Image.fromarray(rgba)
im.save("test.bmp")
```
