# Определение примера графика

Определим функцию, которая строит простой линейный график с подписями осей x и y и заголовком.

```python
def example_plot(ax):
    ax.plot([1, 2])
    ax.set_xlabel('x-label', fontsize=12)
    ax.set_ylabel('y-label', fontsize=12)
    ax.set_title('Title', fontsize=14)
```
