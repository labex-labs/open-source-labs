# リストからの要素の削除

要素の値またはインデックスを使って要素を削除できます。

```python
# Using the value
names.remove('Curtis')

# Using the index
del names[1]
```

要素を削除すると、穴が空くことはありません。他の要素が下に移動して空いたスペースを埋めます。要素が複数回登場する場合、`remove()` は最初の登場箇所のみを削除します。
