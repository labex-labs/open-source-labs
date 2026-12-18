# 패키지 가져오기 구조의 복잡성 이해

이 단계에서는 WebIDE에서 제공된 `structly` 패키지를 살펴봅니다. Python 패키지를 사용하다 보면 모듈을 가져오는 과정이 복잡하고 장황해질 수 있습니다. 그러면 코드를 읽고 작성하기 어려워집니다. 이 실습에서는 문제를 자세히 살펴보고 가져오기 과정을 단순화하는 방법을 배웁니다.

## 현재 가져오기 구조

먼저 터미널을 열고 프로젝트 디렉터리로 이동합니다. 프로젝트 관련 파일은 이 디렉터리에 있습니다. `cd`는 디렉터리를 바꾸는 명령입니다.

```bash
cd ~/project
```

프로젝트 디렉터리에서 `structly` 패키지의 현재 구조를 확인합니다. Python 패키지는 관련 모듈을 정리하는 방법입니다. `ls -la`를 사용하면 숨김 파일을 포함해 `structly` 안의 파일과 디렉터리를 나열할 수 있습니다.

```bash
ls -la structly
```

`structly`에는 여러 Python 모듈이 있습니다. 모듈에는 코드에서 사용할 함수와 클래스가 들어 있지만, 현재는 그 기능을 사용하려면 긴 가져오기 문을 작성해야 합니다. 예를 들면 다음과 같습니다.

```python
from structly.structure import Structure
from structly.reader import read_csv_as_instances
from structly.tableformat import create_formatter, print_table
```

이처럼 긴 가져오기 경로는 코드에서 반복해서 사용할 때 번거롭고, 읽기 어렵게 만들어 이해와 디버깅을 방해할 수 있습니다. 이 실습에서는 가져오기를 단순하게 만들도록 패키지를 구성합니다.

패키지의 `__init__.py` 파일을 살펴보겠습니다. 이 파일은 패키지를 가져올 때 실행되며, 패키지를 초기화하고 필요한 가져오기를 설정하는 데 사용할 수 있습니다.

```bash
cat structly/__init__.py
```

`__init__.py`는 비어 있거나 코드가 거의 없을 수 있습니다. 다음 단계에서 가져오기 문을 단순화하도록 이 파일을 수정합니다.

## 목표

실습을 마치면 앞에서 본 긴 경로 대신 다음처럼 간단한 가져오기 문을 사용할 수 있습니다.

```python
from structly import Structure, read_csv_as_instances, create_formatter, print_table
```

또는 다음처럼 사용할 수 있습니다.

```python
from structly import *
```

이렇게 하면 코드가 더 깔끔해지고 다루기 쉬워지며, 작성과 유지 관리에 드는 시간과 노력도 줄어듭니다.
