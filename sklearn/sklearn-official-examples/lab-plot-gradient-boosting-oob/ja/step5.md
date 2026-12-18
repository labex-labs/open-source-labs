# 結果をプロットする

このステップでは、検証曲線と最初のモデルが記録したOOB損失を比較します。ログ損失は小さいほど良い値です。各段階で評価に使う部分集合が異なるため、OOB曲線は変動することがあります。破線は交差検証で選択した段階を示します。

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
