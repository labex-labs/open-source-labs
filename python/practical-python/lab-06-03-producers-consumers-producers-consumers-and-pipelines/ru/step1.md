# Задачи производителя - потребителя

Генераторы тесно связаны с различными формами _задач производителя - потребителя_.

```python
# Producer
def produce_lines(lines):
    for line in lines:
        yield line

# Consumer
for line in produce_lines(["first", "second"]):
    print(line)
```

`yield` генерирует значения, которые `for` потребляет.
