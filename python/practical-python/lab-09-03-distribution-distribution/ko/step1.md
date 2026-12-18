# setup.py 파일 만들기

이 단계에서는 제공된 파일로 작은 패키지를 준비합니다. 이 실습은 기존 프로젝트의 `setup.py` 작업 흐름을 사용합니다. 새 실습 작업 공간을 사용하고, 파일을 복사하기 전에 `porty-app` 디렉터리가 이미 있는지 확인하세요.

```bash
cd ~/project
ls
```

이미 같은 이름의 프로젝트가 있으면 계속하기 전에 안전하게 보관하세요. 새 작업 공간에서 Python 모듈은 `porty` 아래에 모으고 데이터 파일은 상위 디렉터리에 둡니다.

```bash
mkdir -p porty-app/porty
cp __init__.py fileparse.py follow.py pcost.py portfolio.py report.py stock.py tableformat.py ticker.py typedproperty.py porty-app/porty/
cp portfolio.csv prices.csv README.txt porty-app/
cd porty-app
```

이 파일을 `~/project/porty-app/setup.py`로 저장하세요. 패키지 검색기는 현재 프로젝트에서 `porty`와 같은 패키지를 찾습니다.

```python
# setup.py
import setuptools

setuptools.setup(
    name="porty",
    version="0.0.1",
    author="Your Name",
    author_email="you@example.com",
    description="Practical Python Code",
    packages=setuptools.find_packages(),
)
```
