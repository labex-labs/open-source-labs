# 선에 레이블 추가하기

`line-with-text.ipynb`의 셀에서 예제를 실행하고 마지막 점 옆의 빨간색 레이블을 찾으세요.

```python
%run line-with-text.py
```

`line-with-text.py`에서 `Line2D`를 상속하는 `MyLine` 클래스를 찾으세요. `set_data`는 텍스트를 마지막 점으로 옮기고 `draw`는 선을 그린 후 텍스트를 그립니다. 새 셀에서 더 짧은 선을 그려 보세요.

```python
line.set_data([0.1, 0.4, 0.7], [0.2, 0.8, 0.3])
assert line.text.get_position() == (0.7, 0.3)
display(fig)
```

레이블이 (0.7, 0.3)의 오른쪽 위에 표시됩니다. 마지막 점을 바꾸고 셀을 다시 실행하세요. 레이블도 함께 움직이나요?
