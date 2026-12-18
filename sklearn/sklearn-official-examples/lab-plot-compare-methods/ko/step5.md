# 비선형 차원 축소를 위한 스펙트럼 임베딩

이 단계에서는 스펙트럼 임베딩을 사용합니다. 그래프 라플라시안의 고유벡터로 점들을 2차원에 표현합니다.

```python
spectral = manifold.SpectralEmbedding(
    n_components=n_components, n_neighbors=n_neighbors, random_state=0
)
S_spectral = spectral.fit_transform(S_points)
```
