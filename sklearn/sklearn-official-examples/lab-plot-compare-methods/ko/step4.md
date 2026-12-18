# 다차원 척도법

이 단계에서는 다차원 척도법(MDS)을 실행합니다. MDS는 점 사이의 쌍별 거리를 보존하려고 합니다. 반복 횟수 제한에 도달하면 수렴하기 전에 계산이 멈출 수 있습니다.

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
