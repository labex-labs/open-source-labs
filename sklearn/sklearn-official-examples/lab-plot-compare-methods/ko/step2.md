# 국소 선형 임베딩

이 단계에서는 국소 선형 임베딩(LLE)의 네 가지 변형을 실행합니다. 각 변형은 가까운 점들을 이용해 저차원 표현을 학습합니다. 마지막 그래프에서 표준 방식, 국소 접선 공간 정렬, 헤시안 방식, 수정 방식을 비교해 보세요.

```python
params = {
    "n_neighbors": n_neighbors,
    "n_components": n_components,
    "eigen_solver": "auto",
    "random_state": 0,
}

lle_standard = manifold.LocallyLinearEmbedding(method="standard", **params)
S_standard = lle_standard.fit_transform(S_points)

lle_ltsa = manifold.LocallyLinearEmbedding(method="ltsa", **params)
S_ltsa = lle_ltsa.fit_transform(S_points)

lle_hessian = manifold.LocallyLinearEmbedding(method="hessian", **params)
S_hessian = lle_hessian.fit_transform(S_points)

lle_mod = manifold.LocallyLinearEmbedding(method="modified", **params)
S_mod = lle_mod.fit_transform(S_points)
```
