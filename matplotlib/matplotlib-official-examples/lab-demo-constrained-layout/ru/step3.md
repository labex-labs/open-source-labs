# Создание подграфиков без constrained layout

Создадим фигуру с четырьмя подграфиками (2 × 2), не используя _constrained layout_. В результате подписи осей будут перекрываться.

```python
fig, axs = plt.subplots(nrows=2, ncols=2, layout=None)

for ax in axs.flat:
    example_plot(ax)
```
