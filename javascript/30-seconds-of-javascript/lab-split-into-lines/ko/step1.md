# 줄로 분할

터미널이나 SSH 세션에서 `node`를 입력합니다. `String.prototype.split()`으로 여러 줄의 문자열을 줄 단위로 나누어 배열을 만듭니다.

정규 표현식 `/\r?\n/`은 LF와 CRLF에 일치하며 단독 CR에는 일치하지 않습니다.

```js
const splitLines = (str) => str.split(/\r?\n/);
```

문자열이 줄바꿈으로 끝나면 배열의 마지막 요소는 빈 문자열입니다.

```js
splitLines("This\nis a\nmultiline\nstring.\n");
// ['This', 'is a', 'multiline', 'string.' , '']
```
