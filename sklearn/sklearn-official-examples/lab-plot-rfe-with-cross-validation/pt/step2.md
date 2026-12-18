# Treinamento e seleção do modelo

Criaremos o objeto RFECV e calcularemos as pontuações de validação cruzada. A estratégia de pontuação `accuracy` otimiza a proporção de amostras classificadas corretamente. Usaremos a regressão logística como estimador e a validação cruzada estratificada k-fold com 5 divisões.

```python
from sklearn.feature_selection import RFECV
from sklearn.model_selection import StratifiedKFold
from sklearn.linear_model import LogisticRegression

min_features_to_select = 1  # Minimum number of features to consider
clf = LogisticRegression()
cv = StratifiedKFold(5)

rfecv = RFECV(
    estimator=clf,
    step=1,
    cv=cv,
    scoring="accuracy",
    min_features_to_select=min_features_to_select,
    n_jobs=2,
)
rfecv.fit(X, y)

print(f"Optimal number of features: {rfecv.n_features_}")
```
