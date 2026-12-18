# 원클래스 SVM 모델 적합

이 단계에서는 학습 데이터만 사용해 `OneClassSVM`을 적합합니다. 적합한 모델로 세 배열의 레이블을 예측하세요. 레이블 `1`은 정상 데이터(inlier), `-1`은 이상치(outlier)를 뜻합니다.

```python
# Fit the model
clf = svm.OneClassSVM(nu=0.1, kernel="rbf", gamma=0.1)
clf.fit(X_train)

# Predict the labels for the training data, regular novel observations, and abnormal novel observations
y_pred_train = clf.predict(X_train)
y_pred_test = clf.predict(X_test)
y_pred_outliers = clf.predict(X_outliers)
```
