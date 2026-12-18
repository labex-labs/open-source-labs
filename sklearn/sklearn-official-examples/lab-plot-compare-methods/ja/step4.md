# 多次元尺度法

このステップでは、多次元尺度法（MDS）を実行します。MDSは、点同士のペアごとの距離を保とうとします。反復回数の上限は計算量を制限するもので、収束する前に処理が終了する場合があります。

```python
md_scaling = manifold.MDS(
    n_components=n_components,
    max_iter=50,
    n_init=4,
    random_state=0,
    normalized_stress=False,
)
S_scaling = md_scaling.fit_transform(S_points)
```
