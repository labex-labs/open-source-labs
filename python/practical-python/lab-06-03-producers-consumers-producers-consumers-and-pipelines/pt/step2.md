# Pipelines de Geradores (Generator Pipelines)

Você pode usar este aspecto dos geradores para configurar pipelines de processamento (como pipes do Unix).

_produtor_ → _processamento_ → _consumidor_

Pipes de processamento têm um produtor de dados inicial, um conjunto de estágios de processamento intermediários e um consumidor final.

**produtor** → _processamento_ → _consumidor_

```python
def producer():
    for item in (1, 2, 3):
        yield item
```

O produtor pode ser um gerador, uma lista ou outro iterável. Aqui, `yield` envia um número por vez para a próxima etapa.

_produtor_ → _processamento_ → **consumidor**

```python
def consumer(s):
    for item in s:
        print(item)
```

O consumidor é um loop for. Ele recebe itens e faz algo com eles.

_produtor_ → **processamento** → _consumidor_

```python
def processing(s):
    for item in s:
        yield item * 2
```

Estágios de processamento intermediários consomem e produzem itens simultaneamente. Eles podem modificar o fluxo de dados. Eles também podem filtrar (descartando itens).

_produtor_ → _processamento_ → _consumidor_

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

Código para configurar o pipeline

```python
a = producer()
b = processing(a)
consumer(b)  # Prints 2, 4, and 6 on separate lines
```

Você notará que os dados fluem incrementalmente através das diferentes funções.

Para este exercício, o programa `stocksim.py` ainda deve estar rodando em segundo plano. Você vai usar a função `follow()` que você escreveu no exercício anterior.
