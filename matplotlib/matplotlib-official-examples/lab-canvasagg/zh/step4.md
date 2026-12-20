# 将渲染器缓冲区提取为 NumPy 数组

也可以直接从内存读取绘制好的像素，这样 CGI 脚本就无需先写入临时图像文件。先调用 `canvas.draw()` 更新渲染器的缓冲区，再用 NumPy 将红、绿、蓝和透明度（RGBA）四个通道的值读为数组。

```python
import numpy as np

canvas.draw()
rgba = np.asarray(canvas.buffer_rgba())
```
