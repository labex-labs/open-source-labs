# Pipelines de générateurs

Vous pouvez utiliser cet aspect des générateurs pour créer des pipelines de traitement (comme les tubes Unix).

_producteur_ → _traitement_ → _consommateur_

Les pipelines de traitement ont un producteur de données initial, un certain nombre d'étapes de traitement intermédiaires et un consommateur final.

**producteur** → _traitement_ → _consommateur_

```python
def producer():
    for item in (1, 2, 3):
        yield item
```

Le producteur peut être un générateur, une liste ou un autre itérable. Ici, `yield` transmet les nombres un à un à l’étape suivante.

_producteur_ → _traitement_ → **consommateur**

```python
def consumer(s):
    for item in s:
        print(item)
```

Le consommateur est une boucle `for`. Il reçoit les éléments et fait quelque chose avec eux.

_producteur_ → **traitement** → _consommateur_

```python
def processing(s):
    for item in s:
        yield item * 2
```

Les étapes de traitement intermédiaires consomment et produisent simultanément des éléments. Elles peuvent modifier le flux de données. Elles peuvent également filtrer (en éliminant des éléments).

_producteur_ → _traitement_ → _consommateur_

```python
def producer():
    for item in (1, 2, 3):
        yield item

def processing(s):
    for item in s:
        yield item * 2

def consumer(s):
    for item in s:
        print(item)
```

Code pour configurer le pipeline

```python
a = producer()
b = processing(a)
consumer(b)  # Prints 2, 4, and 6 on separate lines
```

Vous remarquerez que les données circulent progressivement à travers les différentes fonctions.

Pour cet exercice, le programme `stocksim.py` devrait toujours être exécuté en arrière-plan. Vous allez utiliser la fonction `follow()` que vous avez écrite dans l'exercice précédent.
