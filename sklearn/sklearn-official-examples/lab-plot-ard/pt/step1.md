# Gerar Conjunto de Dados Sintético

Nesta etapa, você gerará 100 amostras com 100 características. Antes da adição de ruído gaussiano, somente dez características contribuem para o alvo. Execute todas as células em ordem usando scikit-learn 1.3 ou posterior, pandas, NumPy, Matplotlib e seaborn. Como há muitas características em relação ao número de amostras, as estimativas por mínimos quadrados podem ser instáveis.

```python
from sklearn.datasets import make_regression

X, y, true_weights = make_regression(
    n_samples=100,
    n_features=100,
    n_informative=10,
    noise=8,
    coef=True,
    random_state=42,
)
```
