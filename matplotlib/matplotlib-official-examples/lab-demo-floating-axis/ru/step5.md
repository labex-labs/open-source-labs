# Создать плавающие оси

В этом шаге мы создадим две плавающие оси, которые будут использоваться для отображения полярной кривой в прямоугольном поле. Для создания плавающих осей мы будем использовать `new_floating_axis()`.

```python
# Create the floating axes
ax1.axis["lat"] = axis = ax1.new_floating_axis(0, 60)
axis.label.set_text(r"$\theta = 60^{\circ}$")
axis.label.set_visible(True)

ax1.axis["lon"] = axis = ax1.new_floating_axis(1, 6)
axis.label.set_text(r"$r = 6$")
```
