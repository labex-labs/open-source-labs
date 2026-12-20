# 异常处理

异常会传播到第一个匹配的 `except` 块。

```python
def grok():
    ...
    raise RuntimeError('Whoa!')   # Exception raised here

def spam():
    grok()                        # Call that will raise exception

def bar():
    try:
        spam()
    except RuntimeError as e:     # Exception caught here
        print("Handled in bar:", e)

def foo():
    try:
        bar()
    except RuntimeError as e:     # Exception does NOT arrive here
        print("Handled in foo:", e)

foo()
```

要处理异常，可在 `except` 块中放置语句。你可以添加任何想要用来处理错误的语句。

```python
def grok():
    raise RuntimeError('Whoa!')

def bar():
    try:
        grok()
    except RuntimeError as e:
        print("Caught:", e)

bar()
```

处理完异常后，执行会从 `try-except` 之后的第一条语句继续。

```python
def grok():
    raise RuntimeError('Whoa!')

def bar():
    try:
        grok()
    except RuntimeError as e:
        print("Caught:", e)
    print("Continuing after the handler")

bar()
```
