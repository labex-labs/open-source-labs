# 테스트 세트에서 선택한 모델 평가

이 단계에서는 선택한 단계 수를 사용해 새 모델을 만들고 전체 학습 데이터에 적합합니다. 따로 남겨 둔 테스트 데이터로 한 번 평가하세요. 이 점수는 모델 선택 과정과 분리해 둡니다.

```python
selected = dict(params, n_estimators=best_n_estimators)
final_model = GradientBoostingClassifier(**selected)
final_model.fit(X_train, y_train)
test_loss = log_loss(y_test, final_model.predict_proba(X_test))
print("Test log loss:", round(test_loss, 3))
```
