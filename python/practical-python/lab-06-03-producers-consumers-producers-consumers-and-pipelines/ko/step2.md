# 제너레이터 파이프라인

제너레이터의 이러한 측면을 사용하여 (Unix 파이프와 같은) 처리 파이프라인을 설정할 수 있습니다.

_생산자_(producer) → _처리_(processing) → _소비자_(consumer)

처리 파이프는 초기 데이터 생산자, 일부 중간 처리 단계 집합 및 최종 소비자를 갖습니다.

**생산자**(producer) → _처리_(processing) → _소비자_(consumer)

```python
def producer():
    for item in (1, 2, 3):
        yield item
```

생산자는 제너레이터, 리스트 또는 다른 이터러블일 수 있습니다. 여기서는 `yield`가 숫자를 하나씩 다음 단계로 전달합니다.

_생산자_(producer) → _처리_(processing) → **소비자**(consumer)

```python
def consumer(s):
    for item in s:
        print(item)
```

소비자는 for-loop 입니다. 항목을 가져와서 무언가를 수행합니다.

_생산자_(producer) → **처리**(processing) → _소비자_(consumer)

```python
def processing(s):
    for item in s:
        yield item * 2
```

중간 처리 단계는 동시에 항목을 소비하고 생성합니다. 데이터 스트림을 수정할 수 있습니다. 또한 필터링 (항목 폐기) 할 수도 있습니다.

_생산자_(producer) → _처리_(processing) → _소비자_(consumer)

```python
def producer():
    for item in (1, 2, 3):
        yield item

def processing(s):
    for item in s:
        yield item * 2

def consumer(s):
    for item in s:
        print(item)
```

파이프라인을 설정하는 코드

```python
a = producer()
b = processing(a)
consumer(b)  # Prints 2, 4, and 6 on separate lines
```

데이터가 다른 함수를 통해 점진적으로 흐르는 것을 알 수 있습니다.

이 연습을 위해 `stocksim.py` 프로그램이 백그라운드에서 계속 실행되어야 합니다. 이전 연습에서 작성한 `follow()` 함수를 사용합니다.
