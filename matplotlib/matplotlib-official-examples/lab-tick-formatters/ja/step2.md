# シンプルなフォーマット

このステップでは、文字列を渡すか関数を `~.Axis.set_major_formatter` または `~.Axis.set_minor_formatter` に渡すことで、単純なフォーマッタをどのように使用するかを示します。2 つのグラフを作成し、1 つは文字列フォーマッタを使用し、もう 1 つは関数フォーマッタを使用します。

```python
fig0, axs0 = plt.subplots(2, 1, figsize=(8, 2))
fig0.suptitle('Simple Formatting')

# A ``str``, using format string function syntax, can be used directly as a
# formatter.  The variable ``x`` is the tick value and the variable ``pos`` is
# tick position.  This creates a StrMethodFormatter automatically.
setup(axs0[0], title="'{x} km'")
axs0[0].xaxis.set_major_formatter('{x} km')

# A function can also be used directly as a formatter. The function must take
# two arguments: ``x`` for the tick value and ``pos`` for the tick position,
# and must return a ``str``. This creates a FuncFormatter automatically.
setup(axs0[1], title="lambda x, pos: str(x-5)")
axs0[1].xaxis.set_major_formatter(lambda x, pos: str(x-5))

fig0.tight_layout()
```
