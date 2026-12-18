# Теоретические границы

Сначала рассмотрим теоретические границы леммы Джонсона — Линденштрасса. Построим график минимального числа размерностей, необходимого для гарантии `eps`-встраивания при возрастающем числе выборок `n_samples`. Искажение, вносимое случайной проекцией `p`, ограничено тем, что с высокой вероятностью `p` задаёт `eps`-встраивание, удовлетворяющее следующему условию:

`(1 - eps) \|u - v\|^2 < \|p(u) - p(v)\|^2 < (1 + eps) \|u - v\|^2`

Здесь `u` и `v` — произвольные строки набора данных формы `(n_samples, n_features)`, а `p` — проекция с помощью случайной гауссовой матрицы `N(0, 1)` формы `(n_components, n_features)` (или разреженной матрицы Ахлиоптаса).

```python
import numpy as np
import matplotlib.pyplot as plt
from sklearn.random_projection import johnson_lindenstrauss_min_dim

# range of admissible distortions
eps_range = np.linspace(0.1, 0.99, 5)
colors = plt.cm.Blues(np.linspace(0.3, 1.0, len(eps_range)))

# range of number of samples (observation) to embed
n_samples_range = np.logspace(1, 9, 9)

plt.figure()
for eps, color in zip(eps_range, colors):
    min_n_components = johnson_lindenstrauss_min_dim(n_samples_range, eps=eps)
    plt.loglog(n_samples_range, min_n_components, color=color)

plt.legend([f"eps = {eps:0.1f}" for eps in eps_range], loc="lower right")
plt.xlabel("Number of observations to eps-embed")
plt.ylabel("Minimum number of dimensions")
plt.title("Johnson-Lindenstrauss bounds:\nn_samples vs n_components")
plt.show()
```
