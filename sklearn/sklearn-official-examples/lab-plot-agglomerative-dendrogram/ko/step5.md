# 덴드로그램 시각화

`scipy.cluster.hierarchy` 모듈의 `dendrogram()` 함수와 원본 코드에서 정의된 `plot_dendrogram()` 함수를 사용하여 덴드로그램을 시각화합니다.

```python
plt.title("Hierarchical Clustering Dendrogram")
plot_dendrogram(model, truncate_mode="level", p=3)
plt.xlabel("Number of points in node (or index of point if no parenthesis).")
plt.show()
```
