# 介绍

本实验使用合成数据集比较两种贝叶斯回归器：自动相关性确定（Automatic Relevance Determination，ARD）和贝叶斯岭回归。第一部分使用普通最小二乘法（OLS）作为基线，比较模型系数与真实系数。最后一部分通过多项式特征扩展拟合 `X` 与 `y` 之间的非线性关系，并绘制 ARD 和贝叶斯岭回归的预测结果及不确定性。

## 虚拟机使用提示

虚拟机启动后，点击左上角切换到 **Notebook** 标签页，即可访问 [Jupyter Notebook](https://support.labex.io/en/labex-vm/jupyter) 进行练习。

有时，你可能需要等待几秒钟，让 Jupyter Notebook 完成加载。由于 Jupyter Notebook 的限制，操作无法自动验证。

如果你在学习过程中遇到问题，可以随时向 Labby 提问。练习结束后请提供反馈，我们会及时处理。
