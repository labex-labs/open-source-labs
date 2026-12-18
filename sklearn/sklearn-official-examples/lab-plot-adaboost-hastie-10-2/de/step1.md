# Daten vorbereiten und Basismodelle erstellen

In diesem Schritt reproduzieren Sie einen historischen Vergleich. Starten Sie dazu im Lab einen neuen Notebook-Kernel. Die ursprüngliche Implementierung von `SAMME.R` ist in scikit-learn 1.6 und späteren Versionen nicht verfügbar. Die erste Zelle lädt das scikit-learn-1.5.2-Wheel für diesen Kernel in ein temporäres Verzeichnis herunter und verwendet die bereits im Lab installierten wissenschaftlichen Bibliotheken. Dafür ist Netzwerkzugriff erforderlich. Prüfen Sie, ob die Zelle `1.5.2` ausgibt. Wenn Sie scikit-learn bereits importiert haben, starten Sie den Kernel neu, bevor Sie diese Zellen der Reihe nach ausführen.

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

Erzeugen Sie einen binären Klassifizierungsdatensatz mit 12.000 Beobachtungen und reservieren Sie die letzten 2.000 für den Test. Trainieren Sie als Basismodelle mit `DecisionTreeClassifier` einen Entscheidungsstumpf mit `max_depth=1` und einen Baum mit `max_depth=9`.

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
