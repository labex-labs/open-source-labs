# Конкатенация наборов данных

Далее мы объединим измерения нитратов и мелкодисперсных частиц в одну таблицу с использованием функции `concat`.

```python
# Concatenate the two dataframes
air_quality = pd.concat([air_quality_pm25, air_quality_no2], axis=0)
```
