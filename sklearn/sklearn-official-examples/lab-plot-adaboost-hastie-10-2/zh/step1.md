# 准备数据和基线模型

本步骤将重现一项历史比较。请在实验环境中启动一个全新的 Notebook 内核。scikit-learn 1.6 及更高版本已不再提供原来的 `SAMME.R` 实现。第一个单元会将 scikit-learn 1.5.2 wheel 下载到此内核的临时目录，并使用实验环境中已有的科学计算库。此操作需要网络连接。请确认输出为 `1.5.2`。如果你已经导入过 scikit-learn，请先重启内核，再按顺序运行这些单元。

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

接下来生成包含 12,000 个样本的二元分类数据集，并将最后 2,000 个样本留作测试集。使用 `DecisionTreeClassifier` 分别拟合最大深度为 `max_depth=1` 的树桩和最大深度为 `max_depth=9` 的决策树，作为基线模型。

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
