# Producer-Consumer Problems

Generators are closely related to various forms of _producer-consumer_ problems.

```python
# Producer
def produce_lines(lines):
    for line in lines:
        yield line

# Consumer
for line in produce_lines(["first", "second"]):
    print(line)
```

`yield` produces values that `for` consumes.
