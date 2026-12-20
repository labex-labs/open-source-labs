# Save the Numpy Array to a Pillow Image

Pass the `rgba` array to Pillow to create an image. You can save it in a format supported by Pillow. Here, the `.bmp` extension selects the BMP format.

```python
from PIL import Image

im = Image.fromarray(rgba)
im.save("test.bmp")
```
