# ボックスサイズのリセット

VM には `index.html` と `style.css` が用意されています。

要素の `width` と `height` が `border` や `padding` によって変わらないようにするには、CSS プロパティ `box-sizing: border-box` を使います。この設定では、要素の `width` と `height` の計算に `padding` と `border` が含まれます。親要素の `box-sizing` の値を引き継ぐには `box-sizing: inherit` を使います。

2 つの `div` 要素に `box-sizing` を設定する例です。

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

この例では、最初の `div` 要素は `box-sizing: border-box` を使い、2 番目は `box-sizing: content-box` を使っています。

右下の「Go Live」をクリックしてポート 8080 で Web サービスを起動します。その後、「Web 8080」タブを更新すると、ページをプレビューできます。
