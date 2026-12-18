# 소스 배포판 만들기

이 단계에서는 실습의 Python 3 인터프리터로 소스 아카이브를 만들고, 아카이브에 들어 있는 파일을 살펴봅니다.

```bash
cd ~/project/porty-app
python3 setup.py sdist
tar -tzf dist/porty-0.0.1.tar.gz
```

`porty-0.0.1` 접두 경로 아래에 `portfolio.csv`, `prices.csv`, `setup.py`, `porty/stock.py`가 있는지 확인하세요. CSV 파일이 빠졌다면 위치와 `MANIFEST.in`의 철자를 확인하고 다시 빌드하세요.
