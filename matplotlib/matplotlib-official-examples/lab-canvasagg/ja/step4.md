# レンダラーバッファを numpy 配列に抽出する

描画したピクセルをメモリから直接読み取ることもできます。CGI スクリプトで中間画像ファイルを作らずに済む方法です。まず `canvas.draw()` でレンダラーのバッファを更新し、NumPy で赤、緑、青、アルファ（RGBA）の値を配列として読み取ります。

```python
import numpy as np

canvas.draw()
rgba = np.asarray(canvas.buffer_rgba())
```
