# 조건에 맞는 배열 요소 제외하기

`reject()`에 조건 함수 `pred`와 배열을 전달합니다. `Array.prototype.filter()`의 콜백에서 `!`로 `pred`의 결과를 반전하므로 조건 함수가 `false`를 반환하는 값만 남습니다.

```js
const reject = (pred, array) => array.filter((...args) => !pred(...args));
```

첫 번째 예제는 짝수를 제외하고 두 번째 예제는 네 글자보다 긴 단어를 제외합니다.

```js
reject((x) => x % 2 === 0, [1, 2, 3, 4, 5]); // [1, 3, 5]
reject((word) => word.length > 4, ["Apple", "Pear", "Kiwi", "Banana"]);
// ['Pear', 'Kiwi']
```
