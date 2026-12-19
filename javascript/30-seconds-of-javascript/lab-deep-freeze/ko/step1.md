# 중첩된 JavaScript 객체와 배열 깊이 프리즈하기

이 단계에서는 배열을 프리즈하면 배열 안의 배열도 보호되는지 확인합니다. `Object.freeze()`를 한 번 호출하면 인수로 전달한 객체만 프리즈됩니다. 중첩된 배열은 별도의 객체입니다.

## 중첩된 각 객체 방문하기

터미널에서 연습 파일 `example.js`를 만듭니다. 중첩된 값이 열거 가능한 문자열 키 아래 저장된 일반 데이터 객체와 배열을 사용합니다.

```bash
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
cat > example.js <<'JS'
function deepFreeze(value, seen = new WeakSet()) {
  if (value === null || typeof value !== "object" || seen.has(value)) {
    return value;
  }
  seen.add(value);
  for (const key of Object.keys(value)) {
    deepFreeze(value[key], seen);
  }
  return Object.freeze(value);
}

module.exports = deepFreeze;
JS
```

첫 번째 조건은 `null`과 원시 값을 건너뜁니다. `WeakSet`은 자식 항목을 방문하기 전에 각 객체를 기록하므로 순환 참조가 있어도 같은 객체를 무한히 다시 방문하지 않습니다. 반복문은 `Object.keys()`가 반환하는 자체 열거 가능 문자열 키를 순회합니다. 심볼 키나 열거 불가능한 키에 저장된 중첩 값은 이 예제의 범위에 포함되지 않습니다.

## strict mode에서 두 단계 모두 테스트하기

다음 명령을 실행합니다. JavaScript 프로그램의 첫 줄에서 strict mode를 활성화합니다. 각 대입문을 별도의 오류 처리기로 감싸므로 첫 번째 대입이 실패해도 두 번째 테스트가 실행됩니다.

```bash
node - <<'JS'
"use strict";
const deepFreeze = require("./example.js");
const val = deepFreeze([1, [2, 3]]);
try { val[0] = 3; } catch (error) { console.log(error.name); }
try { val[1][0] = 4; } catch (error) { console.log(error.name); }
console.log(JSON.stringify(val));
JS
```

두 대입이 거부된 다음 배열이 변경되지 않은 상태로 출력되어야 합니다.

```text
TypeError
TypeError
[1,[2,3]]
```

첫 번째 `TypeError`는 바깥 배열에 대한 오류입니다. 두 번째 오류는 중첩 배열도 프리즈되었음을 보여 줍니다. strict mode가 없으면 이러한 쓰기 실패가 조용히 무시될 수 있습니다.
