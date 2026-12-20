# Extrair o Buffer do Renderer para um Array Numpy

Também é possível ler os pixels diretamente da memória, o que evita criar um arquivo de imagem intermediário em um script CGI. Primeiro, chame `canvas.draw()` para atualizar o buffer do renderizador. Em seguida, use o NumPy para ler os valores de vermelho, verde, azul e alfa (RGBA) como um array.

```python
import numpy as np

canvas.draw()
rgba = np.asarray(canvas.buffer_rgba())
```
