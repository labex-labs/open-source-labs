# Incorporação Isomap

Nesta etapa, você executará o Isomap. Ele estima as distâncias ao longo da variedade usando caminhos em um grafo de vizinhança. O valor `p=1` seleciona a distância de Manhattan para a métrica local.

```python
isomap = manifold.Isomap(n_neighbors=n_neighbors, n_components=n_components, p=1)
S_isomap = isomap.fit_transform(S_points)
```
