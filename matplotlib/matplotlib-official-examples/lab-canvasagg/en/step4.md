# Extract the Renderer Buffer to a Numpy Array

You can also read the rendered pixels directly from memory, which is useful in a CGI script that does not need an intermediate image file. Call `canvas.draw()` first so the renderer has an up-to-date buffer. Then use NumPy to view the red, green, blue and alpha (RGBA) values as an array.

```python
import numpy as np

canvas.draw()
rgba = np.asarray(canvas.buffer_rgba())
```
