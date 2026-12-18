# サンプルデータを生成する

このステップでは、`sklearn.datasets` モジュールの `make_blobs` 関数を使ってサンプルデータセットを生成します。`make_blobs` は、n次元空間上の点からなるデータセットを生成し、各点をk個のクラスタのいずれかに割り当てます。ここでは、2次元空間に300個の点を生成し、クラスタ数を3、標準偏差を0.5に設定します。

```python
centers = [[1, 1], [-1, -1], [1, -1]]
X, labels_true = make_blobs(
    n_samples=300, centers=centers, cluster_std=0.5, random_state=0
)
```
