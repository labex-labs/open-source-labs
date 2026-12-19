# 일치하는 항목이 있는 배열 요소 모두 유지하기

이 단계에서는 `id`가 두 번 이상 나타나는 객체를 모두 유지합니다. 두 객체의 ID가 같아도 다른 값이 있을 수 있으므로 두 레코드를 모두 남겨야 합니다.

## 서로 다른 위치 비교하기

터미널에서 연습 파일 `example.js`에 헬퍼를 저장합니다.

```bash
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
cat > example.js <<'JS'
const filterUniqueBy = (arr, fn) =>
  arr.filter((v, i) =>
    arr.some((x, j) => i !== j && fn(v, x, i, j))
  );

module.exports = filterUniqueBy;
JS
```

각 항목에 대해 `some`은 일치하는 항목이 하나 이상 있는지 찾습니다. 조건 `i !== j`는 항목이 자기 자신과 일치하는 것을 막습니다. 콜백에는 두 값과 그 인덱스가 전달됩니다. 바깥쪽 `filter`는 일치하는 항목이 있는 각각의 항목을 유지합니다.

## ID로 일치 항목 찾기

```bash
node - <<'JS'
const filterUniqueBy = require('./example.js');
const rows = [
  { id: 0, value: 'a' },
  { id: 1, value: 'b' },
  { id: 2, value: 'c' },
  { id: 3, value: 'd' },
  { id: 0, value: 'e' }
];
const byId = (a, b) => a.id === b.id;
console.log(filterUniqueBy(rows, byId));
console.log(filterUniqueBy(rows.slice(0, 4), byId));
JS
```

ID가 `0`인 두 레코드가 원래 순서대로 모두 남는지 확인합니다. 짧은 입력에서는 마지막 객체를 제외하므로 나머지 ID는 각각 한 번씩만 나타납니다.

```text
[ { id: 0, value: 'a' }, { id: 0, value: 'e' } ]
[]
```

이 함수는 일치하는 레코드를 모두 유지합니다. 일치 그룹을 객체 하나로 합치지 않습니다. 입력이 크면 반복 검색으로 비교 횟수가 제곱에 비례해 늘어날 수 있습니다.
