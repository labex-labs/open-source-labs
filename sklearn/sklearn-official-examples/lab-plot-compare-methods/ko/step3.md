# Isomap 임베딩

이 단계에서는 Isomap을 실행합니다. Isomap은 이웃 그래프의 경로를 따라 거리를 계산해 다양체를 따라가는 거리를 추정합니다. 국소 거리 측정 방식으로 맨해튼 거리를 선택하려면 `p=1`을 사용합니다.

```python
isomap = manifold.Isomap(n_neighbors=n_neighbors, n_components=n_components, p=1)
S_isomap = isomap.fit_transform(S_points)
```
