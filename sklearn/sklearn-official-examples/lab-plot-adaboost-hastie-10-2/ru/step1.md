# Подготовка данных и базовых моделей

На этом шаге вы воспроизведёте историческое сравнение. Сначала перезапустите ядро ноутбука в лабораторной работе. Реализация `SAMME.R` недоступна в scikit-learn 1.6 и новее. Первая ячейка загружает wheel-пакет scikit-learn 1.5.2 во временный каталог для этого ядра и использует уже установленные в лабораторной работе научные библиотеки. Для загрузки нужен доступ к сети. Убедитесь, что ячейка выводит `1.5.2`. Если scikit-learn уже импортировали, перезапустите ядро, прежде чем выполнять эти ячейки по порядку.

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

Создайте набор данных для бинарной классификации из 12 000 наблюдений и оставьте последние 2 000 для тестирования. В качестве базовых моделей обучите пень с `max_depth=1` и дерево с `max_depth=9`, используя `DecisionTreeClassifier`.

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
