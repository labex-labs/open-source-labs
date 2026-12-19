# JavaScript에서 함수 호출 또는 값 반환하기

이 단계에서는 함수 또는 일반 값을 받는 헬퍼를 만듭니다. `1`을 반환하는 함수와 숫자 `1` 자체의 차이를 생각해 보세요.

## 두 가지 입력 처리하기

터미널에서 실습 파일 `example.js`를 만듭니다.

```bash
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
cat > example.js <<'JS'
const callOrReturn = (fn, ...args) =>
  typeof fn === "function" ? fn(...args) : fn;

module.exports = callOrReturn;
JS
```

나머지 매개변수 `...args`는 첫 번째 인수 뒤에 오는 모든 인수를 모읍니다. `fn`이 일반적으로 호출할 수 있는 함수라면 전개 구문으로 해당 인수를 순서대로 전달합니다. 헬퍼는 호출 결과를 반환합니다. 그렇지 않으면 원래 값을 반환하고 추가 인수는 무시합니다. 여기서는 일반 함수를 사용하세요. 클래스 생성자도 타입은 `"function"`이지만 `new` 없이 이런 방식으로 호출할 수 없습니다.

## 결과 비교하기

```bash
node - <<'JS'
const callOrReturn = require('./example.js');
console.log(callOrReturn((x) => x + 1, 1));
console.log(callOrReturn(1, 1));
console.log(callOrReturn((a, b) => a - b, 7, 3));
console.log(callOrReturn(false, 1));
JS
```

순서대로 `2`, `1`, `4`, `false`가 출력되는지 확인합니다. 첫 호출은 입력을 증가시킵니다. 두 번째는 숫자를 그대로 반환합니다. 세 번째는 두 인수의 순서를 확인합니다. 마지막은 `false` 값도 유지됨을 보여 줍니다.
