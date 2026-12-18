# エラー数を計算する

このステップでは、学習点のうち外れ値として拒否された数、通常のテスト点のうち拒否された数、シミュレーション用異常データのうち正常データと分類された数を数えます。それぞれの件数を、対応するデータセットのサイズと比べてください。

```python
# Count the number of errors
n_error_train = y_pred_train[y_pred_train == -1].size
n_error_test = y_pred_test[y_pred_test == -1].size
n_error_outliers = y_pred_outliers[y_pred_outliers == 1].size
```
