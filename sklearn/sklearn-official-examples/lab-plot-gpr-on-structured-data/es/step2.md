# Visualizar la matriz de similitud de secuencias

Podemos utilizar nuestro `SequenceKernel` para calcular la matriz de similitud entre secuencias. Representaremos esta matriz utilizando una mapa de colores, donde los colores más brillantes indican una mayor similitud.

```python
import matplotlib.pyplot as plt

X = np.array(["AGCT", "AGC", "AACT", "TAA", "AAA", "GAACA"])

kernel = SequenceKernel()
K = kernel(X)
D = kernel.diag(X)

plt.figure(figsize=(8, 5))
plt.imshow(np.diag(D**-0.5).dot(K).dot(np.diag(D**-0.5)))
plt.xticks(np.arange(len(X)), X)
plt.yticks(np.arange(len(X)), X)
plt.title("Sequence similarity under the kernel")
plt.show()
```
