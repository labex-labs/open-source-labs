# Restablecimiento de Box-Sizing

`index.html` y `style.css` ya están disponibles en la máquina virtual.

Para evitar que `width` y `height` de un elemento se vean afectados por `border` o `padding`, usa la propiedad CSS `box-sizing: border-box`. Esta incluye `padding` y `border` en el cálculo de `width` y `height` del elemento. Si quieres heredar la propiedad `box-sizing` de un elemento padre, usa `box-sizing: inherit`.

Este es un ejemplo del uso de `box-sizing` con dos elementos `div`:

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

En este ejemplo, el primer elemento `div` tiene `box-sizing: border-box` y el segundo elemento `div` tiene `box-sizing: content-box`.

Haz clic en Go Live, en la esquina inferior derecha, para iniciar el servicio web en el puerto 8080. Después, actualiza la pestaña Web 8080 para previsualizar la página.
