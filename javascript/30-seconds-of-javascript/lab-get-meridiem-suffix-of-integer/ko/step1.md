# JavaScript에서 정수 시각을 AM 또는 PM으로 변환하기

이 단계에서는 정수 시각을 `am` 또는 `pm`을 붙인 12시간제 형식으로 표시합니다. 자정은 `12am`, 정오는 `12pm`이어야 합니다. `24`에도 이 두 결과 중 어느 것이 적용되어야 하는지 생각해 보세요.

## 시각 정규화하기

터미널에서 실습 파일 `example.js`를 만듭니다. 함수는 자정부터 지난 시간을 나타내는 안전한 정수를 입력으로 받습니다.

```bash
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
cat > example.js <<'JS'
const getMeridiemSuffixOfInteger = (num) => {
  const hour = ((num % 24) + 24) % 24;
  const suffix = hour < 12 ? "am" : "pm";
  return (hour % 12 || 12) + suffix;
};

module.exports = getMeridiemSuffixOfInteger;
JS
```

JavaScript의 나머지 연산자는 음수 입력에서 음수 결과를 낼 수 있습니다. `24`를 더한 다음 다시 나머지를 구하면 시각이 `0`부터 `23`까지의 범위로 들어옵니다. `hour % 12`는 자정과 정오에 0을 반환합니다. 대체값 `|| 12`는 두 경계 시각을 12로 표시합니다.

## 날짜 경계 확인하기

```bash
node - <<'JS'
const formatHour = require('./example.js');
for (const n of [-1, 0, 11, 12, 13, 24, 25]) {
  console.log(n, formatHour(n));
}
JS
```

각 입력과 결과를 비교합니다.

```text
-1 11pm
0 12am
11 11am
12 12pm
13 1pm
24 12am
25 1am
```

자정 한 시간 전은 이전 날의 `11pm`입니다. `25`는 다음 날 자정에서 한 시간 지난 시각이므로 접미사는 `am`입니다. 이 함수는 시각만 표시하며 날짜나 시간대는 보존하지 않습니다.
