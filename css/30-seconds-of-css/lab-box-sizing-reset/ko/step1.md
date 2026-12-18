# CSS box-sizing 초기화하기

`index.html`과 `style.css` 파일은 VM에 이미 준비되어 있습니다.

요소의 `width`와 `height`가 `border`나 `padding`의 영향을 받지 않게 하려면 CSS 속성 `box-sizing: border-box`를 사용하세요. 이 설정은 요소의 `width`와 `height`를 계산할 때 `padding`과 `border`도 포함합니다. 부모 요소의 `box-sizing` 값을 상속하려면 `box-sizing: inherit`를 사용하세요.

다음은 두 `div` 요소에 `box-sizing` 속성을 적용한 예입니다.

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

이 예에서 첫 번째 `div` 요소에는 `box-sizing: border-box`가 적용되고, 두 번째 `div` 요소에는 `box-sizing: content-box`가 적용됩니다.

오른쪽 아래의 `Go Live`를 클릭해 포트 `8080`에서 웹 서비스를 실행하세요. 그런 다음 `Web 8080` 탭을 새로 고쳐 웹 페이지를 미리 보세요.
