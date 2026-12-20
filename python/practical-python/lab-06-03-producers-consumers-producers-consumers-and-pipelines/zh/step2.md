# 生成器管道

你可以利用生成器的这一特性来设置处理管道（类似于 Unix 管道）。

**生产者** → **处理** → **消费者**

处理管道有一个初始数据生产者、一些中间处理阶段和一个最终消费者。

**生产者** → **处理** → **消费者**

```python
def producer():
    for item in (1, 2, 3):
        yield item
```

生产者可以是生成器、列表或其他可迭代对象。这里的 `yield` 每次向管道传递一个数字。

**生产者** → **处理** → **消费者**

```python
def consumer(s):
    for item in s:
        print(item)
```

消费者是一个 `for` 循环。它获取项目并对其进行处理。

**生产者** → **处理** → **消费者**

```python
def processing(s):
    for item in s:
        yield item * 2
```

中间处理阶段同时消费和生产项目。它们可能会修改数据流。它们也可以进行过滤（丢弃项目）。

**生产者** → **处理** → **消费者**

```python
def producer():
    for item in (1, 2, 3):
        yield item

def processing(s):
    for item in s:
        yield item * 2

def consumer(s):
    for item in s:
        print(item)
```

设置管道的代码

```python
a = producer()
b = processing(a)
consumer(b)  # Prints 2, 4, and 6 on separate lines
```

你会注意到数据会逐步流经不同的函数。

对于这个练习，`stocksim.py` 程序应该仍在后台运行。你将使用在前一个练习中编写的 `follow()` 函数。
