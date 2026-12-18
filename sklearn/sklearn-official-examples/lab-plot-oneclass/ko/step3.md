# 오류 개수 계산

이 단계에서는 거부된 학습 데이터, 거부된 일반 테스트 데이터, 그리고 정상 데이터로 분류된 모의 이상치의 수를 셉니다. 각 개수를 해당 데이터 세트의 전체 크기와 비교하세요.

```python
# Count the number of errors
n_error_train = y_pred_train[y_pred_train == -1].size
n_error_test = y_pred_test[y_pred_test == -1].size
n_error_outliers = y_pred_outliers[y_pred_outliers == 1].size
```
