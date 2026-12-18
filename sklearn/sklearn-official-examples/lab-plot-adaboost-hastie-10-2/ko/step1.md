# 데이터 준비 및 기준 모델 생성

이 단계에서는 과거의 비교 실험을 재현합니다. 실습에서 새 노트북 커널을 시작하세요. 실수형 `SAMME.R` 구현은 scikit-learn 1.6 이상에서 사용할 수 없습니다. 첫 번째 셀은 scikit-learn 1.5.2 휠을 임시 디렉터리에 내려받아 이 커널에서 사용하고, 실습 환경에 이미 있는 과학 계산 라이브러리를 함께 사용합니다. 이 과정에는 네트워크 연결이 필요합니다. 출력 버전이 `1.5.2`인지 확인하세요. scikit-learn을 이미 가져온 적이 있다면 아래 셀을 실행하기 전에 커널을 다시 시작합니다.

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

관측값 12,000개로 이진 분류 데이터 세트를 만들고 마지막 2,000개는 테스트용으로 남겨 둡니다. 기준 모델로 `DecisionTreeClassifier`를 사용해 `max_depth=1`인 결정 스텀프와 `max_depth=9`인 트리를 적합합니다.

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
