# 折れ線にラベルを付ける

`line-with-text.ipynb` のセルでサンプルを実行し、最後の点のそばに赤いラベルが表示されることを確認します。

```python
%run line-with-text.py
```

`line-with-text.py` を開き、`Line2D` を継承した `MyLine` を探します。`set_data` は最後の点に文字を移動し、`draw` は線を描いてから文字を描きます。新しいセルで短い折れ線を試しましょう。

```python
line.set_data([0.1, 0.4, 0.7], [0.2, 0.8, 0.3])
assert line.text.get_position() == (0.7, 0.3)
display(fig)
```

ラベルは (0.7, 0.3) の少し右上に表示されます。最後の点を変更してセルを再実行し、ラベルも移動するか確認しましょう。
