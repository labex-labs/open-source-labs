# JavaScript 조건에 맞는 첫 번째 인수 찾기

이 단계에서는 누락된 값, 빈 문자열, `NaN`을 건너뛰는 함수를 만듭니다. `0`이나 `false`도 건너뛰어야 할까요? 이 연습에서는 둘 다 유효한 값입니다.

## 조건 함수로 함수 만들기

터미널에서 연습 파일 `example.js`를 만듭니다.

```bash
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
cat > example.js <<'JS'
const coalesceFactory =
  (validator) =>
  (...args) =>
    args.find(validator);

module.exports = coalesceFactory;
JS
```

바깥 함수는 조건 함수를 받아 다른 함수를 반환합니다. 반환된 함수는 클로저를 통해 `validator`에 접근합니다. 나머지 매개변수는 인수들을 배열로 모읍니다. `find` 메서드는 조건 함수가 참으로 판단하는 첫 번째 요소를 반환합니다. 일치하는 값이 없으면 `undefined`를 반환합니다.

## 건너뛸 값 선택하기

```bash
node - <<'JS'
const coalesceFactory = require('./example.js');
const customCoalesce = coalesceFactory(
  (v) => ![null, undefined, "", NaN].includes(v)
);
console.log(customCoalesce(undefined, null, NaN, "", "Waldo"));
console.log(customCoalesce(null, 0, 7));
console.log(customCoalesce("", false, true));
console.log(customCoalesce(null, NaN));
JS
```

각기 다른 줄에 `Waldo`, `0`, `false`, `undefined`가 출력되어야 합니다. `includes` 메서드는 `NaN`을 인식할 수 있습니다. 조건 함수는 지정된 목록에 있는 값만 거부합니다. 인수 자체의 참·거짓 여부를 검사하면 두 번째와 세 번째 결과를 잘못 거부하게 됩니다.
