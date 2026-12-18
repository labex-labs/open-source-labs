# Список с плавающими заголовками разделов

В ВМ уже предоставлены `index.html` и `style.css`.

Для создания списка с плавающими заголовками для каждого раздела следуйте шагам:

1. Примените `overflow-y: auto` к контейнеру списка, чтобы разрешить вертикальное переполнение.
2. Используйте `display: grid` для внутреннего контейнера (`<dl>`), чтобы создать макет с двумя колонками.
3. Установите заголовки (`<dt>`) в `grid-column: 1`, а содержимое (`<dd>`) в `grid-column: 2`.
4. Наконец, примените `position: sticky` и `top: 0.5rem` к заголовкам, чтобы создать эффект плавающей надписи.

Вот HTML-код:

```html
<div class="container">
  <div class="floating-stack">
    <dl>
      <dt>A</dt>
      <dd>Algeria</dd>
      <dd>Angola</dd>

      <dt>B</dt>
      <dd>Benin</dd>
      <dd>Botswana</dd>
      <dd>Burkina Faso</dd>
      <dd>Burundi</dd>

      <dt>C</dt>
      <dd>Cabo Verde</dd>
      <dd>Cameroon</dd>
      <dd>Central African Republic</dd>
      <dd>Chad</dd>
      <dd>Comoros</dd>
      <dd>Congo, Democratic Republic of the</dd>
      <dd>Congo, Republic of the</dd>
      <dd>Cote d'Ivoire</dd>

      <dt>D</dt>
      <dd>Djibouti</dd>

      <dt>E</dt>
      <dd>Egypt</dd>
      <dd>Equatorial Guinea</dd>
      <dd>Eritrea</dd>
      <dd>Eswatini (formerly Swaziland)</dd>
      <dd>Ethiopia</dd>
    </dl>
  </div>
</div>
```

Вот CSS-код:

```css
.container {
  display: grid;
  place-items: center;
  min-height: 400px;
}

.floating-stack {
  background: #455a64;
  color: #fff;
  height: 80vh;
  width: 320px;
  border-radius: 1rem;
  overflow-y: auto;
}

.floating-stack > dl {
  margin: 0 0 1rem;
  display: grid;
  grid-template-columns: 2.5rem 1fr;
  align-items: center;
}

.floating-stack dt {
  position: sticky;
  top: 0.5rem;
  left: 0.5rem;
  font-weight: bold;
  background: #263238;
  color: #cfd8dc;
  height: 2rem;
  width: 2rem;
  border-radius: 50%;
  padding: 0.25rem 1rem;
  grid-column: 1;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  box-sizing: border-box;
}

.floating-stack dd {
  grid-column: 2;
  margin: 0;
  padding: 0.75rem;
}

.floating-stack > dl:first-of-type > dd:first-of-type {
  margin-top: 0.25rem;
}
```

Нажмите кнопку `Go Live` в правом нижнем углу, чтобы запустить веб-сервис на порту 8080. Затем обновите вкладку **Web 8080**, чтобы просмотреть веб-страницу.
