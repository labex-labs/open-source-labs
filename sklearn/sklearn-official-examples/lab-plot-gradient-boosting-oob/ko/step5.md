# 결과 그래프

이 단계에서는 검증 곡선과 첫 번째 모델이 기록한 OOB 손실을 비교합니다. 로그 손실은 값이 작을수록 좋습니다. 단계마다 평가에 사용되는 하위 집합이 달라 OOB 곡선은 변동할 수 있습니다. 점선은 교차 검증으로 선택한 단계를 표시합니다.

```python
import matplotlib.pyplot as plt

stages = np.arange(1, params["n_estimators"] + 1)
plt.figure(figsize=(10, 5))
plt.plot(stages, cv_scores, label="Five-fold CV")
plt.plot(stages, clf.oob_scores_, label="OOB")
plt.axvline(best_n_estimators, color="red", linestyle="--", label="CV choice")
plt.xlabel("Number of iterations")
plt.ylabel("Log loss")
plt.legend()
plt.show()
```
