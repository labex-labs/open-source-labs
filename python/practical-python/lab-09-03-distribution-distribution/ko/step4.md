# 코드 설치

이 단계에서는 아카이브를 전용 가상 환경에 설치합니다. 실습 이미지에는 이미 `pip`와 빌드 도구가 있습니다. `--without-pip` 옵션은 pip 설치 과정을 생략하고, `--system-site-packages` 옵션은 설치된 도구를 이 환경에서 사용할 수 있게 합니다. 이 환경은 시스템 패키지를 볼 수 있습니다.

```bash
cd ~/project/porty-app/dist
python3 -m venv --without-pip --system-site-packages ~/project/porty-env
~/project/porty-env/bin/python -m pip install --no-index --no-build-isolation ./porty-0.0.1.tar.gz
```

설치에는 로컬 아카이브와 기존 빌드 도구를 사용합니다. `porty-0.0.1`이 성공적으로 설치되었는지 확인하세요. 아카이브가 없으면 빌드 단계로 돌아가세요.
