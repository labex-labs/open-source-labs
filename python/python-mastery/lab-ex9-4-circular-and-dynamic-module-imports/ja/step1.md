# インポートの問題を理解する

この手順では、Python パッケージ内の依存関係をたどります。WebIDE でターミナルを開き、プロジェクトのルートからファイルを確認してください。`structly` フォルダーには `tableformat` パッケージがあります。

```bash
cd ~/project
ls structly/tableformat
cat structly/tableformat/formatter.py
cat structly/tableformat/formats/text.py
```

`formatter.py` で `class TableFormatter(ABC)` と、そのクラス定義より下にある 3 つのインポートを探します。ミックスインはこの同じファイルで定義されています。`formats/text.py` では、親モジュールから `TableFormatter` をインポートしている箇所を確認してください。

```python
from ..formatter import TableFormatter
```

テキストフォーマッターを定義する時点で、基底クラスが存在している必要があります。親モジュールがクラスを定義する前にテキストフォーマッターを読み込もうとすると、何が起きるでしょうか。
