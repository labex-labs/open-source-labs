# Многомерное шкалирование

На этом шаге примените многомерное шкалирование (MDS). Оно старается сохранить попарные расстояния между точками. Предел числа итераций ограничивает вычисления и может остановить алгоритм до сходимости.

```python
md_scaling = manifold.MDS(
    n_components=n_components,
    max_iter=50,
    n_init=4,
    random_state=0,
    normalized_stress=False,
)
S_scaling = md_scaling.fit_transform(S_points)
```
