# Создание подграфиков с constrained layout

Создадим те же четыре подграфика (2 × 2), но на этот раз включим _constrained layout_. Он автоматически расположит подграфики так, чтобы объекты осей и подписи не перекрывались.

```python
fig, axs = plt.subplots(nrows=2, ncols=2, layout='constrained')

for ax in axs.flat:
    example_plot(ax)
```
