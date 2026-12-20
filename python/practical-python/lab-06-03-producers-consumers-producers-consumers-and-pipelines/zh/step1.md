# 生产者 - 消费者问题

生成器与各种形式的**生产者 - 消费者**问题密切相关。

```python
# Producer
def produce_lines(lines):
    for line in lines:
        yield line

# Consumer
for line in produce_lines(["first", "second"]):
    print(line)
```

`yield` 产生值，`for` 循环消费这些值。
