# データとベースラインモデルを準備する

このステップでは、過去に行われた比較を再現します。まず、Lab の新しいノートブックカーネルを起動してください。元の `SAMME.R` 実装は scikit-learn 1.6以降では利用できません。最初のセルは、このカーネル用に scikit-learn 1.5.2 の wheel を一時ディレクトリへダウンロードし、Lab にインストール済みの科学計算ライブラリを使います。実行にはネットワーク接続が必要です。`1.5.2` と表示されることを確認してください。すでに scikit-learn をインポートしている場合は、以下のセルを順番に実行する前にカーネルを再起動してください。

```python
import subprocess
import sys
import tempfile

if "sklearn" in sys.modules:
    raise RuntimeError("Restart the kernel before this example")
wheel_dir = tempfile.TemporaryDirectory()
subprocess.run(
    [sys.executable, "-m", "pip", "install", "--quiet", "--only-binary=:all:",
     "--no-deps", "--target", wheel_dir.name, "scikit-learn==1.5.2"],
    check=True,
)
sys.path.insert(0, wheel_dir.name)
import sklearn

print(sklearn.__version__)
```

観測値を12,000件含む二値分類データセットを生成し、最後の2,000件をテスト用に取り分けます。`DecisionTreeClassifier` を使い、`max_depth=1` の深さ1の決定木（決定株）と、`max_depth=9` の決定木をベースラインとして学習させます。

```python
from sklearn import datasets
from sklearn.model_selection import train_test_split
from sklearn.tree import DecisionTreeClassifier

X, y = datasets.make_hastie_10_2(n_samples=12_000, random_state=1)

n_estimators = 100
learning_rate = 1.0

X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=2_000, shuffle=False
)

dt_stump = DecisionTreeClassifier(max_depth=1, min_samples_leaf=1, random_state=1)
dt_stump.fit(X_train, y_train)
dt_stump_err = 1.0 - dt_stump.score(X_test, y_test)

dt = DecisionTreeClassifier(max_depth=9, min_samples_leaf=1, random_state=1)
dt.fit(X_train, y_train)
dt_err = 1.0 - dt.score(X_test, y_test)
```
