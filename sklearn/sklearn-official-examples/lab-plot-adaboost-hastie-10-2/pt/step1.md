# Preparar os dados e modelos base

Nesta etapa, você reproduzirá uma comparação histórica. Comece com um kernel novo do notebook. A implementação original de `SAMME.R` não está disponível no scikit-learn 1.6 ou posterior. A primeira célula baixa o wheel do scikit-learn 1.5.2 para um diretório temporário deste kernel e usa as bibliotecas científicas já instaladas no laboratório. É necessário acesso à rede. Confira se a célula imprime `1.5.2`. Se você já tiver importado o scikit-learn, reinicie o kernel antes de executar estas células em ordem.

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

Gere um conjunto de classificação binária com 12.000 observações e reserve as últimas 2.000 para teste. Use `DecisionTreeClassifier` para ajustar uma árvore de decisão rasa com `max_depth=1` e outra com `max_depth=9` como referências.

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
