# Générer des données d'exemple

Dans cette étape, vous allez générer un jeu de données d'exemple à l'aide de la fonction `make_blobs` du module `sklearn.datasets`. La fonction `make_blobs` crée un ensemble de points dans un espace à n dimensions, chaque point appartenant à l'un des k groupes. Nous allons générer 300 points en deux dimensions, répartis en 3 groupes, avec un écart-type de 0,5.

```python
centers = [[1, 1], [-1, -1], [1, -1]]
X, labels_true = make_blobs(
    n_samples=300, centers=centers, cluster_std=0.5, random_state=0
)
```
