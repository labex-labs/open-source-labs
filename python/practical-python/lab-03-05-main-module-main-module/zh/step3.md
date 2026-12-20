# `__main__` 检查

作为主脚本运行的模块通常采用以下约定：

```python
# prog.py
def main():
    print("Running as the main program")

if __name__ == '__main__':
    main()
```

`if` 语句内包含的语句将成为主程序。
