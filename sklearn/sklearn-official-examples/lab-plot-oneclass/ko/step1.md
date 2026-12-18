# 필요한 라이브러리 가져오기 및 데이터 생성

NumPy를 사용해 두 개의 군집을 이루는 학습 데이터를 생성합니다. 노트북에서 셀을 순서대로 실행하세요. 일반 테스트 데이터는 학습 데이터와 같은 분포에서 추출합니다. 균등 분포에서 추출한 데이터는 모의 이상치로 사용하지만, 일부는 군집 안에 들어갈 수도 있습니다.

```python
import numpy as np
import matplotlib.pyplot as plt
from sklearn import svm
from matplotlib.lines import Line2D

np.random.seed(42)

# Generate train data
X = 0.3 * np.random.randn(100, 2)
X_train = np.r_[X + 2, X - 2]

# Generate some regular novel observations
X = 0.3 * np.random.randn(20, 2)
X_test = np.r_[X + 2, X - 2]

# Generate some abnormal novel observations
X_outliers = np.random.uniform(low=-4, high=4, size=(20, 2))
```
