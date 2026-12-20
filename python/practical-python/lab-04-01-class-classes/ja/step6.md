# クラスのスコープ

クラスには独自の名前空間があります。メソッド内で `move` とだけ書いても、同じクラスのメソッドは自動的には参照されません。現在のインスタンスで呼び出すには `self.move` を使います。

```python
class Player:
    def __init__(self, x, y):
        self.x = x
        self.y = y
        self.health = 100

    def move(self, dx, dy):
        self.x += dx
        self.y += dy

    def left(self, amt):
        # move(-amt, 0) would look for a function outside the class.
        self.move(-amt, 0)
```

インスタンスで操作を行いたい場合は、常に明示的に参照します (たとえば、`self`)。

このセットの演習から、前のセクションの既存のコードに一連の変更を加え始めます。演習 3.18 の動作するバージョンがあることが重要です。それがない場合は、`Solutions/3_18` ディレクトリにある解決策コードから作業してください。コピーしても構いません。
