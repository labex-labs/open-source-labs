# 绘制结果

在本步骤中，你将比较验证曲线与第一个模型记录的 OOB 损失。对数损失越小越好。由于每个阶段都使用不同的子集进行评估，OOB 曲线可能会有波动。虚线标出通过交叉验证选出的阶段。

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
