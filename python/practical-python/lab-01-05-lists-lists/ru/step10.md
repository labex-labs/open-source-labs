# Упражнение 1.22: Добавление, вставка и удаление элементов

Используйте метод `append()`, чтобы добавить символ `'RHT'` в конец `symlist`.

```python
>>> symlist.append('RHT') # append 'RHT'
>>> symlist
['HPQ', 'AAPL', 'AIG', 'MSFT', 'YHOO', 'GOOG', 'RHT']
>>>
```

Используйте метод `insert()`, чтобы вставить символ `'AA'` в качестве второго элемента списка.

```python
>>> symlist.insert(1, 'AA') # Insert 'AA' as the second item in the list
>>> symlist
['HPQ', 'AA', 'AAPL', 'AIG', 'MSFT', 'YHOO', 'GOOG', 'RHT']
>>>
```

Используйте метод `remove()`, чтобы удалить `'MSFT'` из списка.

```python
>>> symlist.remove('MSFT') # Remove 'MSFT'
>>> symlist
['HPQ', 'AA', 'AAPL', 'AIG', 'YHOO', 'GOOG', 'RHT']
>>>
```

Добавьте дублирующийся элемент `'YHOO'` в конец списка.

_Примечание: для списка вполне нормально иметь дублирующие значения._

```python
>>> symlist.append('YHOO') # Append 'YHOO'
>>> symlist
['HPQ', 'AA', 'AAPL', 'AIG', 'YHOO', 'GOOG', 'RHT', 'YHOO']
>>>
```

Используйте метод `index()`, чтобы найти первую позицию `'YHOO'` в списке.

```python
>>> symlist.index('YHOO') # Find the first index of 'YHOO'
4
>>> symlist[4]
'YHOO'
>>>
```

Подсчитайте, сколько раз `'YHOO'` встречается в списке:

```python
>>> symlist.count('YHOO')
2
>>>
```

Удалите первое вхождение `'YHOO'`.

```python
>>> symlist.remove('YHOO') # Remove first occurrence 'YHOO'
>>> symlist
['HPQ', 'AA', 'AAPL', 'AIG', 'GOOG', 'RHT', 'YHOO']
>>>
```

Для информации: нет метода для поиска или удаления всех вхождений элемента. Однако, мы увидим элегантный способ сделать это в разделе 2.
