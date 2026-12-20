# 自底向上的风格

函数被视为构建模块。较小/较简单的模块先出现。

```python
# myprogram.py
def foo(x):
    ...

def bar(x):
    ...
    foo(x)          # Defined above
    ...

def spam(x):
    ...
    bar(x)          # Defined above
    ...

spam(42)            # Code that uses the functions appears at the end
```

后面的函数基于前面的函数构建。同样，这只是一种风格问题。在上面的程序中，唯一重要的是对 `spam(42)` 的调用要放在最后。
