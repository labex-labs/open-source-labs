# パッケージのインポートの複雑さを理解する

この手順では、WebIDE で提供された `structly` パッケージを調べます。Python パッケージを使い始めると、モジュールのインポートが複雑で冗長になることがあります。そのため、コードの読み書きが難しくなる場合があります。この Lab では、その問題を確認し、インポートを簡潔にする方法を学びます。

## 現在のインポート構成

まずターミナルを開きます。ターミナルでは、コンピューターのオペレーティングシステムを操作できます。次に、Python プロジェクトのファイルが置かれているプロジェクトディレクトリに移動します。`cd` は「change directory」の略で、ディレクトリを変更するコマンドです。

```bash
cd ~/project
```

プロジェクトディレクトリに移動したら、`structly` パッケージの現在の構成を確認します。Python のパッケージは、関連するモジュールを整理する仕組みです。`ls -la` を使うと、隠しファイルを含む `structly` 内のファイルとディレクトリを一覧表示できます。

```bash
ls -la structly
```

`structly` パッケージには複数の Python モジュールがあります。これらのモジュールには、コードで利用できる関数やクラスが含まれています。ただし、現状では機能を使うために長いインポート文が必要です。たとえば次のようになります。

```python
from structly.structure import Structure
from structly.reader import read_csv_as_instances
from structly.tableformat import create_formatter, print_table
```

こうした長いインポートパスは、何度も使う場合に特に入力が面倒です。また、コードの可読性も低下します。この Lab では、インポートを簡潔にできるようパッケージを整理します。

まず、パッケージの `__init__.py` の内容を確認します。`__init__.py` は Python パッケージ内の特別なファイルで、パッケージのインポート時に実行されます。パッケージの初期化や、必要なインポートの設定に使えます。

```bash
cat structly/__init__.py
```

`__init__.py` は空か、ごくわずかなコードだけを含んでいるでしょう。次の手順では、このファイルを変更してインポート文を簡潔にします。

## 目標

この Lab の最後には、より簡潔なインポート文を使えるようにします。先ほどの長いパスの代わりに、次のように書けます。

```python
from structly import Structure, read_csv_as_instances, create_formatter, print_table
```

または、次のようにも書けます。

```python
from structly import *
```

このようなインポート文を使うと、コードがすっきりして扱いやすくなり、作成や保守にかかる手間も減ります。
