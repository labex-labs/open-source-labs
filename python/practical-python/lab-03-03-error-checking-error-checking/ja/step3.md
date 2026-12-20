# 例外処理

例外は最初の一致する `except` に伝播します。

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

例外を処理するには、`except` ブロックに文を記述します。エラーを処理するために必要な任意の文を追加できます。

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

処理後、実行は `try-except` の直後の最初の文から再開されます。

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
