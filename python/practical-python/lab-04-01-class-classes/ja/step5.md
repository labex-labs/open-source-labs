# インスタンス メソッド

インスタンス メソッドは、オブジェクトのインスタンスに適用される関数です。

```python
class Player:
    def __init__(self, x, y):
        self.x = x
        self.y = y
        self.health = 100

    def move(self, dx, dy):
        self.x += dx
        self.y += dy
```

オブジェクト自体は常に最初の引数として渡されます。

```python
a = Player(2, 3)
a.move(1, 2)  # self is a, dx is 1, and dy is 2
print(a.x, a.y)  # 3 5
```

慣例として、インスタンスは `self` と呼ばれます。ただし、実際に使用される名前は重要ではありません。オブジェクトは常に最初の引数として渡されます。この引数を `self` と呼ぶのは、単に Python のプログラミング スタイルにすぎません。
