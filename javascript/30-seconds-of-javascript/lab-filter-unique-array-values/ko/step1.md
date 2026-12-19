# JavaScript 배열에서 반복 값을 한 번씩 추출하기

이 단계에서는 각 값의 첫 위치와 마지막 위치를 비교해 두 번 이상 나타나는 서로 다른 값만 반환합니다. `[1, 2, 2, 3, 4, 4, 5]`에서는 어떤 값이 남아야 할까요?

## 반복된 값 찾기

터미널에서 프로젝트 디렉터리에 연습용 `example.js` 파일을 만듭니다.

```bash
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
cat > example.js <<'JS'
const filterUnique = (arr) => {
  return [...new Set(arr)].filter(
    value => arr.indexOf(value) !== arr.lastIndexOf(value)
  );
};

module.exports = filterUnique;
JS
```

`Set`은 각 값을 처음 나타난 순서대로 한 번씩만 유지합니다. 전개 연산자는 이를 배열로 바꿉니다. 각 값에 대해 원래 배열에서 `indexOf`와 `lastIndexOf`를 비교합니다. 위치가 다르면 해당 값이 두 번 이상 나타난 것입니다. 이 방식은 문자열과 유한한 숫자에 적용됩니다. 두 검색 모두 `-1`을 반환하므로 반복된 `NaN` 값은 찾을 수 없습니다.

## 결과 확인하기

```bash
node - <<'JS'
const filterUnique = require('./example.js');
console.log(filterUnique([1, 2, 2, 3, 4, 4, 5]));
console.log(filterUnique([4, 2, 2, 4, 4]));
console.log(filterUnique([1, 2, 3]));
JS
```

다음 배열이 표시된 순서대로 나와야 합니다.

```text
[ 2, 4 ]
[ 4, 2 ]
[]
```

두 번째 입력에는 `4`가 세 번 있지만 출력에는 한 번만 포함됩니다. 입력에서 먼저 나왔기 때문에 `2`보다 앞에 있습니다. 마지막 배열에는 반복된 값이 없습니다. 검증을 위해 파일을 보관하세요.
