# Preparar los datos y los modelos de referencia

En este paso reproducirás una comparación histórica. Empieza con un kernel nuevo del notebook del laboratorio. La implementación original de `SAMME.R` no está disponible en scikit-learn 1.6 ni en versiones posteriores. La primera celda descarga el paquete wheel de scikit-learn 1.5.2 en un directorio temporal para este kernel y usa las bibliotecas científicas que ya están instaladas en el laboratorio. Se necesita acceso a la red. Comprueba que la salida muestre `1.5.2`. Si ya has importado scikit-learn, reinicia el kernel antes de ejecutar estas celdas en orden.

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

Genera un conjunto de datos de clasificación binaria con 12 000 observaciones y reserva las últimas 2 000 para las pruebas. Usa `DecisionTreeClassifier` para ajustar dos modelos de referencia: un árbol de decisión de profundidad uno (un tocón) con `max_depth=1` y un árbol con `max_depth=9`.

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
