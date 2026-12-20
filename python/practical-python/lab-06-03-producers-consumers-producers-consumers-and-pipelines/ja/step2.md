# ジェネレータパイプライン

ジェネレータのこの側面を使って、処理パイプライン（Unix パイプのようなもの）を設定することができます。

_生産者_ → _処理_ → _消費者_

処理パイプには、初期のデータ生産者と、いくつかの中間処理段階と、最終的な消費者があります。

**生産者** → _処理_ → _消費者_

```python
def producer():
    for item in (1, 2, 3):
        yield item
```

生成元にはジェネレーター、リストなどのイテラブルを使えます。ここでは `yield` が数値を 1 つずつ次の処理に渡します。

_生産者_ → _処理_ → **消費者**

```python
def consumer(s):
    for item in s:
        print(item)
```

消費者は for ループです。項目を取得して、それらを使って何かを行います。

_生産者_ → **処理** → _消費者_

```python
def processing(s):
    for item in s:
        yield item * 2
```

中間処理段階は、同時に項目を消費して生成します。データストリームを変更する場合があります。また、フィルタリング（項目を破棄する）もできます。

_生産者_ → _処理_ → _消費者_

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

パイプラインを設定するコード

```python
a = producer()
b = processing(a)
consumer(b)  # Prints 2, 4, and 6 on separate lines
```

データが異なる関数を通じて徐々に流れることに気付くでしょう。

このエクササイズでは、`stocksim.py` プログラムがまだバックグラウンドで実行されている必要があります。前のエクササイズで書いた `follow()` 関数を使います。
