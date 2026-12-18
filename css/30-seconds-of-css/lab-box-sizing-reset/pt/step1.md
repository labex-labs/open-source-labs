# Redefinir box-sizing

`index.html` e `style.css` já foram fornecidos na VM.

Para que as dimensões definidas por `width` e `height` não sejam afetadas por `border` ou `padding`, use a propriedade CSS `box-sizing: border-box`. Ela inclui `padding` e `border` no cálculo de `width` e `height`. Para herdar `box-sizing` de um elemento pai, use `box-sizing: inherit`.

Aqui está um exemplo de como usar a propriedade `box-sizing` com dois elementos `div`:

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

Neste exemplo, o primeiro elemento `div` tem `box-sizing: border-box`, e o segundo elemento `div` tem `box-sizing: content-box`.

Por favor, clique em 'Go Live' no canto inferior direito para executar o serviço web na porta 8080. Em seguida, você pode atualizar a aba **Web 8080** para visualizar a página web.
