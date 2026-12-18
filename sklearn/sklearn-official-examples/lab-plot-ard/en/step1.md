# Generate Synthetic Dataset

In this step, you will generate 100 samples with 100 features. Only ten features contribute to the target before Gaussian noise is added. Run all cells in order using scikit-learn 1.3 or later, pandas, NumPy, Matplotlib and seaborn. With so many features relative to the sample count, least squares estimates can be unstable.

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
