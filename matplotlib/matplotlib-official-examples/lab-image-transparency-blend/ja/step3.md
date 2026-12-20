# 透明度をブレンドする

`imshow`を使ってデータをプロットする際に透明度を含める最も簡単な方法は、データの形状に合う配列を`alpha`引数に渡すことです。

```python
# Create an alpha channel of linearly increasing values moving to the right.
alphas = np.ones(weights.shape)
alphas[:, 30:] = np.linspace(1, 0, 70)

# Create the figure and image
fig, ax = plt.subplots()
ax.imshow(greys)
ax.imshow(weights, alpha=alphas, **imshow_kwargs)
ax.set_axis_off()
plt.show()
```
