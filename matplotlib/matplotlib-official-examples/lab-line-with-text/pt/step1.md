# Adicionar um rótulo a uma linha

Execute o exemplo em uma célula de `line-with-text.ipynb`. Encontre o rótulo vermelho ao lado do último ponto.

```python
%run line-with-text.py
```

Abra `line-with-text.py` e procure `MyLine`, uma subclasse de `Line2D`. O método `set_data` move o texto até o último ponto. O método `draw` desenha a linha e depois o texto. Experimente uma linha mais curta em outra célula.

```python
line.set_data([0.1, 0.4, 0.7], [0.2, 0.8, 0.3])
assert line.text.get_position() == (0.7, 0.3)
display(fig)
```

O rótulo deve aparecer um pouco acima e à direita de (0.7, 0.3). Altere o último ponto e execute a célula novamente. O rótulo acompanha o ponto?
