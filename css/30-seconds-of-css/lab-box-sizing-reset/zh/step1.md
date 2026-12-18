# 盒模型大小重置

虚拟机中已提供 `index.html` 和 `style.css`。

若要让元素的 `width` 和 `height` 不受 `border` 或 `padding` 影响，请使用 CSS 属性 `box-sizing: border-box`。该属性会将 `padding` 和 `border` 纳入元素 `width` 和 `height` 的计算。如果要从父元素继承 `box-sizing` 属性，请使用 `box-sizing: inherit`。

下面的示例展示了如何对两个 `div` 元素设置 `box-sizing`：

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

在此示例中，第一个 `div` 元素的 `box-sizing` 为 `border-box`，第二个为 `content-box`。

请点击右下角的“Go Live”，在端口 8080 上运行 Web 服务。随后刷新“Web 8080”标签页预览网页。
