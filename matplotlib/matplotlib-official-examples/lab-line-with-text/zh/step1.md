# 给折线加上标签

在 `line-with-text.ipynb` 的代码单元格中运行示例，找到最后一个点旁边的红色标签。

```python
%run line-with-text.py
```

打开 `line-with-text.py`，找到继承自 `Line2D` 的 `MyLine` 类。`set_data` 将文字移到最后一个点，`draw` 先画线再绘制文字。在新单元格中试试更短的折线。

```python
line.set_data([0.1, 0.4, 0.7], [0.2, 0.8, 0.3])
assert line.text.get_position() == (0.7, 0.3)
display(fig)
```

标签应出现在 (0.7, 0.3) 的右上方。改变最后一个点的坐标并重新运行单元格，观察标签是否跟着移动。
