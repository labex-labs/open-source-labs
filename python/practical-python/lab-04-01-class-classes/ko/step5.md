# 인스턴스 메서드 (Instance Methods)

인스턴스 메서드는 객체의 인스턴스에 적용되는 함수입니다.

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

객체 자체는 항상 첫 번째 인수로 전달됩니다.

```python
a = Player(2, 3)
a.move(1, 2)  # self is a, dx is 1, and dy is 2
print(a.x, a.y)  # 3 5
```

관례적으로, 인스턴스는 `self`라고 불립니다. 하지만 실제로 사용되는 이름은 중요하지 않습니다. 객체는 항상 첫 번째 인수로 전달됩니다. 이 인수를 `self`라고 부르는 것은 단지 파이썬 프로그래밍 스타일일 뿐입니다.
