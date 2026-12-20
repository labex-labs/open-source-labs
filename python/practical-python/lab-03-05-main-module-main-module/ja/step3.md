# `__main__` のチェック

メインスクリプトとして実行されるモジュールでは、この規則を使用するのが標準的な慣習です。

```python
# prog.py
def main():
    print("Running as the main program")

if __name__ == '__main__':
    main()
```

`if` 文の中に囲まれた文が、「main」プログラムになります。
