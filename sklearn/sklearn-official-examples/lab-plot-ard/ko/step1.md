# 합성 데이터 세트 생성

이 단계에서는 특징 100개와 샘플 100개를 생성합니다. 가우시안 잡음을 더하기 전에는 특징 중 10개만 목표값에 기여합니다. 셀을 순서대로 실행하세요. scikit-learn 1.3 이상과 pandas, NumPy, Matplotlib, seaborn을 사용합니다. 샘플 수에 비해 특징이 많으면 최소제곱 추정값이 불안정해질 수 있습니다.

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
