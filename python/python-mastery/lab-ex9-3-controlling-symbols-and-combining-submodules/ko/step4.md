# 더 나은 코드 구성을 위한 모듈 분할

이 단계에서는 호출 측의 가져오기 경로를 그대로 유지하면서 포맷 모듈을 패키지로 바꿉니다.

Python 프로젝트가 커지면 하나의 모듈 파일이 커지고 서로 관련은 있지만 구별되는 구성 요소를 여럿 포함할 수 있습니다. 이럴 때 모듈을 하위 모듈이 있는 패키지로 나누면 코드를 더 체계적으로 정리하고 유지 관리와 확장을 쉽게 할 수 있습니다.

## 현재 구조 이해

`tableformat.py`는 큰 모듈의 예입니다. 데이터를 서로 다른 방식으로 형식화하는 여러 포매터 클래스를 포함합니다.

- `TableFormatter`(기본 클래스): 다른 포매터 클래스의 기본 구조와 메서드를 정의하며, 하위 클래스가 이를 상속하고 구현합니다.
- `TextTableFormatter`: 데이터를 일반 텍스트로 형식화합니다.
- `CSVTableFormatter`: 데이터를 CSV(쉼표로 구분된 값) 형식으로 형식화합니다.
- `HTMLTableFormatter`: 데이터를 HTML(Hypertext Markup Language) 형식으로 형식화합니다.

포매터 유형마다 별도 파일을 두는 패키지 구조로 모듈을 재구성합니다. 그러면 코드가 더 모듈화되어 관리하기 쉬워집니다.

## 1단계: 모듈 살펴보기

각 시험은 새 Python 프로세스에서 실행해 이전에 가져온 모듈이 재사용되지 않도록 하세요.

```bash
cd ~/project/structly
ls tableformat.py
```

## 2단계: 새 패키지 구조 만들기

패키지에 사용할 새 디렉터리 구조를 만듭니다. `tableformat` 디렉터리와 그 안의 `formats` 하위 디렉터리를 만드세요.

```bash
mkdir -p tableformat/formats
```

`mkdir` 명령은 디렉터리를 만듭니다. `-p` 옵션은 필요한 상위 디렉터리도 함께 만든다는 뜻입니다. `tableformat`이 없으면 먼저 만들고 그 안에 `formats`를 만듭니다.

## 3단계: 원본 파일 이동 및 이름 변경

원본 `tableformat.py`를 새 구조로 옮기고 이름을 `formatter.py`로 바꿉니다.

```bash
mv tableformat.py tableformat/formatter.py
```

`mv` 명령은 파일을 옮기거나 이름을 바꿉니다. 이 명령은 `tableformat.py`를 `tableformat` 디렉터리로 옮기면서 `formatter.py`로 이름을 변경합니다.

## 4단계: 코드를 별도 파일로 나누기

각 포매터용 파일을 만들고 관련 코드를 해당 파일로 옮깁니다.

### 1. 기본 포매터 파일 만들기

이동한 `tableformat/formatter.py`를 엽니다. 실습의 세 가지 간단한 출력 형식을 처리하는 다음 구현으로 파일의 전체 내용을 바꾸세요. 이 코드는 선택적인 형식 인수를 생략합니다.

```python
# Base TableFormatter class and utility functions

__all__ = ['TableFormatter', 'print_table', 'create_formatter']

class TableFormatter:
    def headings(self, headers):
        '''
        Emit table headings.
        '''
        raise NotImplementedError()

    def row(self, rowdata):
        '''
        Emit a single row of table data.
        '''
        raise NotImplementedError()

def print_table(objects, columns, formatter):
    '''
    Make a nicely formatted table from a list of objects and attribute names.
    '''
    formatter.headings(columns)
    for obj in objects:
        rowdata = [getattr(obj, name) for name in columns]
        formatter.row(rowdata)

def create_formatter(fmt):
    '''
    Create an appropriate formatter given an output format name.
    '''
    if fmt == 'text':
        from .formats.text import TextTableFormatter
        return TextTableFormatter()
    elif fmt == 'csv':
        from .formats.csv import CSVTableFormatter
        return CSVTableFormatter()
    elif fmt == 'html':
        from .formats.html import HTMLTableFormatter
        return HTMLTableFormatter()
    else:
        raise ValueError(f'Unknown format {fmt}')
```

`__all__`은 `from module import *`를 사용할 때 가져올 심볼을 지정합니다. 여기서는 `TableFormatter`, `print_table`, `create_formatter`만 가져오도록 합니다.

`TableFormatter`는 다른 포매터 클래스의 기본 클래스입니다. 하위 클래스에서 구현할 `headings`와 `row` 두 메서드를 정의합니다.

`print_table`은 객체 목록, 열 이름 목록, 포매터 객체를 받아 데이터를 형식화된 표로 출력하는 유틸리티 함수입니다.

`create_formatter`는 형식 이름을 받아 해당 포매터 객체를 반환하는 팩터리 함수입니다.

수정한 뒤 파일을 저장하고 편집기를 종료하세요.

### 2. 텍스트 포매터 만들기

```bash
touch tableformat/formats/text.py
```

이 파일에는 `TextTableFormatter` 클래스만 추가합니다.

```python
# Text formatter implementation

__all__ = ['TextTableFormatter']

from ..formatter import TableFormatter

class TextTableFormatter(TableFormatter):
    '''
    Emit a table in plain-text format
    '''
    def headings(self, headers):
        print(' '.join('%10s' % h for h in headers))
        print(('-'*10 + ' ')*len(headers))

    def row(self, rowdata):
        print(' '.join('%10s' % d for d in rowdata))
```

`__all__`은 `from module import *`를 사용할 때 `TextTableFormatter`만 가져오도록 지정합니다.

`from ..formatter import TableFormatter` 문은 상위 디렉터리에 있는 `formatter.py`에서 `TableFormatter`를 가져옵니다.

`TextTableFormatter`는 `TableFormatter`를 상속하고 `headings`, `row` 메서드를 구현해 데이터를 일반 텍스트로 형식화합니다.

수정한 뒤 파일을 저장하고 편집기를 종료하세요.

### 3. CSV 포매터 만들기

```bash
touch tableformat/formats/csv.py
```

이 파일에는 `CSVTableFormatter` 클래스만 추가합니다.

```python
# CSV formatter implementation

__all__ = ['CSVTableFormatter']

from ..formatter import TableFormatter

class CSVTableFormatter(TableFormatter):
    '''
    Output data in CSV format.
    '''
    def headings(self, headers):
        print(','.join(headers))

    def row(self, rowdata):
        print(','.join(str(d) for d in rowdata))
```

이전과 마찬가지로 `__all__`을 지정하고 `TableFormatter`를 가져온 뒤 `headings`, `row` 메서드를 구현해 데이터를 CSV 형식으로 형식화합니다.

수정한 뒤 파일을 저장하고 편집기를 종료하세요.

### 4. HTML 포매터 만들기

```bash
touch tableformat/formats/html.py
```

이 파일에는 `HTMLTableFormatter` 클래스만 추가합니다.

```python
# HTML formatter implementation

__all__ = ['HTMLTableFormatter']

from ..formatter import TableFormatter

class HTMLTableFormatter(TableFormatter):
    '''
    Output data in HTML format.
    '''
    def headings(self, headers):
        print('<tr>', end='')
        for h in headers:
            print(f'<th>{h}</th>', end='')
        print('</tr>')

    def row(self, rowdata):
        print('<tr>', end='')
        for d in rowdata:
            print(f'<td>{d}</td>', end='')
        print('</tr>')
```

다시 `__all__`을 지정하고 `TableFormatter`를 가져온 뒤 `headings`, `row` 메서드를 구현해 데이터를 HTML 형식으로 형식화합니다.

수정한 뒤 파일을 저장하고 편집기를 종료하세요.

## 5단계: 패키지 초기화 파일 만들기

Python에서 `__init__.py` 파일은 디렉터리를 패키지로 표시합니다. `tableformat`과 `formats` 디렉터리 모두에 이 파일을 만드세요.

### 1. `tableformat` 패키지용 파일 만들기

```bash
touch tableformat/__init__.py
```

파일에 다음 내용을 추가하세요.

```python
# Re-export the original symbols from tableformat.py
from .formatter import create_formatter, print_table

__all__ = ['create_formatter', 'print_table']
```

이 선언은 `create_formatter`와 `print_table`을 패키지 수준에서 사용할 수 있게 합니다. 각 포매터 클래스는 계속 개별 모듈에 둡니다.

수정한 뒤 파일을 저장하고 편집기를 종료하세요.

### 2. `formats` 패키지용 파일 만들기

```bash
touch tableformat/formats/__init__.py
```

이 파일은 비워 두거나 간단한 독스트링을 추가해도 됩니다.

```python
'''
Format implementations for different output formats.
'''
```

독스트링은 `formats` 패키지의 역할을 간략히 설명합니다.

수정한 뒤 파일을 저장하고 편집기를 종료하세요.

## 6단계: 새 구조 테스트

변경 사항이 올바르게 작동하는지 확인하기 위한 간단한 테스트를 만듭니다.

```bash
cd ~/project
touch test_tableformat.py
```

`test_tableformat.py` 파일에 다음 내용을 추가하세요.

```python
# Test the tableformat package restructuring

from structly import *

# Create formatters of each type
text_fmt = create_formatter('text')
csv_fmt = create_formatter('csv')
html_fmt = create_formatter('html')

# Define some test data
class TestData:
    def __init__(self, name, value):
        self.name = name
        self.value = value

# Create a list of test objects
data = [
    TestData('apple', 10),
    TestData('banana', 20),
    TestData('cherry', 30)
]

# Test text formatter
print("\nText Format:")
print_table(data, ['name', 'value'], text_fmt)

# Test CSV formatter
print("\nCSV Format:")
print_table(data, ['name', 'value'], csv_fmt)

# Test HTML formatter
print("\nHTML Format:")
print_table(data, ['name', 'value'], html_fmt)
```

이 테스트는 `structly` 패키지에서 필요한 함수와 클래스를 가져오고 각 유형의 포매터를 만든 뒤 테스트 데이터를 정의합니다. 그런 다음 각 포매터로 해당 형식의 데이터를 출력해 시험합니다.

파일을 저장하고 편집기를 종료한 다음 시험을 실행하세요.

```bash
python3 test_tableformat.py
```

같은 데이터가 텍스트, CSV, HTML의 세 형식으로 표시되어야 합니다. 예상한 출력이 나오면 코드 재구성이 성공한 것입니다.

이 예제에서는 고정된 값을 사용합니다. 임의의 텍스트를 처리할 때는 CSV 작성기로 인용과 이스케이프를 처리하고, HTML로 표시하기 전에 값을 이스케이프하세요.
