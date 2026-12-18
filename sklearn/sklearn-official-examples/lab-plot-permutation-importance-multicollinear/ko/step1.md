# 랜덤 포레스트 분류기 학습

이 단계에서는 위스콘신 유방암 데이터 세트를 불러오고 랜덤 포레스트 모델을 적합합니다. Matplotlib 3.9 이상을 사용하고 모든 셀을 같은 노트북에서 순서대로 실행하세요. 나중에 특징을 줄인 모델과 비교할 수 있도록 테스트 정확도를 기록해 두세요.

```python
from collections import defaultdict
import numpy as np
import matplotlib.pyplot as plt
from scipy.cluster import hierarchy
from scipy.spatial.distance import squareform
from scipy.stats import spearmanr
from sklearn.datasets import load_breast_cancer
from sklearn.ensemble import RandomForestClassifier
from sklearn.inspection import permutation_importance
from sklearn.model_selection import train_test_split

data = load_breast_cancer()
X, y = data.data, data.target
X_train, X_test, y_train, y_test = train_test_split(X, y, random_state=42)

clf = RandomForestClassifier(n_estimators=100, random_state=42)
clf.fit(X_train, y_train)
print("Accuracy on test data: {:.2f}".format(clf.score(X_test, y_test)))
```
