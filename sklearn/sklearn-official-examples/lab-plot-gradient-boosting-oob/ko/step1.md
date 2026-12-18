# 데이터 생성

이 단계에서는 `make_classification`으로 특징 3개와 클래스 2개를 가진 관측값 1,000개를 생성합니다. scikit-learn 1.3 이상을 사용하고 모든 셀을 하나의 노트북에서 실행하세요. 관측값의 20%는 마지막 테스트용으로 따로 둡니다.

```python
import numpy as np
from sklearn.datasets import make_classification
from sklearn.model_selection import train_test_split

X, y = make_classification(n_samples=1000, n_features=3, n_informative=3,
                           n_redundant=0, n_classes=2, random_state=1)
X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.2, stratify=y, random_state=1
)
```
