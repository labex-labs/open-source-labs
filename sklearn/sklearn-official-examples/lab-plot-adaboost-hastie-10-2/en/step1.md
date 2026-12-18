# Prepare the data and baseline models

In this step, you will reproduce a historical comparison. Start with a fresh notebook kernel in the lab. The original `SAMME.R` implementation is unavailable in scikit-learn 1.6 and later. The first cell downloads the scikit-learn 1.5.2 wheel into a temporary directory for this kernel and uses the scientific libraries already in the lab. It needs network access. Check that it prints `1.5.2`. If you have already imported scikit-learn, restart the kernel before running these cells in order.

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

Generate a binary classification dataset with 12,000 observations and reserve the last 2,000 for testing. Use `DecisionTreeClassifier` to fit a stump with `max_depth=1` and a tree with `max_depth=9` as baselines.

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
