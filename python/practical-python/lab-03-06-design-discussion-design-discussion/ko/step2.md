# 심오한 아이디어: "덕 타이핑 (Duck Typing)"

[덕 타이핑 (Duck Typing)](https://en.wikipedia.org/wiki/Duck_typing)은 객체가 특정 목적에 사용될 수 있는지 여부를 결정하는 컴퓨터 프로그래밍 개념입니다. 이는 [덕 테스트 (duck test)](https://en.wikipedia.org/wiki/Duck_test)의 적용입니다.

> 만약 그것이 오리처럼 보이고, 오리처럼 헤엄치고, 오리처럼 꽥꽥거린다면, 아마도 그것은 오리일 것이다.

두 번째 `read_data()`는 CSV의 각 줄을 문자열로 제공하는 이터러블을 받습니다. 파일이나 다른 데이터 소스에서 줄을 읽어 올 수 있습니다.

```python
import csv

def read_data(lines):
    records = []
    for row in csv.reader(lines):
        records.append(row)
    return records
```

포트폴리오 파일 두 개와 문자열 리스트를 사용해 보세요. 세 가지 모두 CSV 텍스트를 한 줄씩 제공합니다. 주석 처리된 예제는 표준 입력을 스트림 끝까지 읽습니다.

```python
import gzip
import sys

# Try each input separately with a matching data source.
with open('portfolio.csv', newline='') as lines:
    data = read_data(lines)

with gzip.open('portfolio.csv.gz', 'rt', newline='') as lines:
    data = read_data(lines)

# Read standard input until end-of-file.
# data = read_data(sys.stdin)

# A list of strings works too.
lines = ['ACME,50,91.1', 'IBM,75,123.45']
data = read_data(lines)
```

이 설계는 상당한 유연성을 제공합니다.

_질문: 이러한 유연성을 받아들여야 할까요, 아니면 거부해야 할까요?_
