# Сброс модели блока

В виртуальной машине уже есть файлы `index.html` и `style.css`.

Чтобы `border` и `padding` не увеличивали итоговые `width` и `height` элемента, задайте CSS-свойство `box-sizing: border-box`. При этом `padding` и `border` учитываются внутри значений `width` и `height`. Если вы хотите наследовать свойство `box-sizing` от родительского элемента, используйте `box-sizing: inherit`.

Ниже показано применение свойства `box-sizing` к двум элементам `div`:

```html
<div class="box">border-box</div>
<div class="box content-box">content-box</div>
```

```css
*,
*::before,
*::after {
  box-sizing: inherit;
}

.box {
  display: inline-block;
  width: 120px;
  height: 120px;
  padding: 8px;
  margin: 8px;
  background: #f24333;
  color: white;
  border: 1px solid #ba1b1d;
  border-radius: 4px;
  box-sizing: border-box;
}

.content-box {
  box-sizing: content-box;
}
```

В этом примере для первого элемента `div` задано `box-sizing: border-box`, а для второго `div` — `box-sizing: content-box`.

Нажмите 'Go Live' в правом нижнем углу, чтобы запустить веб-сервис на порту 8080. Затем обновите вкладку **Web 8080**, чтобы просмотреть страницу.
