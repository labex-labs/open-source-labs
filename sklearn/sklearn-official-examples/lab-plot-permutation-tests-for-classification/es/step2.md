# Puntuación de la prueba de permutación con los datos originales

A continuación, calculamos la `permutación_test_score` utilizando el conjunto de datos iris original y el clasificador `SVC` con la puntuación de `exactitud` para evaluar el modelo en cada ronda.

```python
from sklearn.svm import SVC
from sklearn.model_selection import StratifiedKFold
from sklearn.model_selection import permutation_test_score

clf = SVC(kernel="linear", random_state=7)
cv = StratifiedKFold(2, shuffle=True, random_state=0)

score_iris, perm_scores_iris, pvalue_iris = permutation_test_score(
    clf, X, y, scoring="accuracy", cv=cv, n_permutations=1000
)
```
