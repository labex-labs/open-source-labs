# Renderer 버퍼를 NumPy 배열로 추출

렌더링한 픽셀을 메모리에서 직접 읽을 수도 있습니다. CGI 스크립트에서 중간 이미지 파일을 만들 필요가 없어 편리합니다. 먼저 `canvas.draw()`를 호출해 렌더러의 버퍼를 갱신합니다. 그런 다음 NumPy로 빨강, 초록, 파랑, 알파(RGBA) 값을 배열로 읽습니다.

```python
import numpy as np

canvas.draw()
rgba = np.asarray(canvas.buffer_rgba())
```
