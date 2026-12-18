# 대체/사용자 지정 키 유형

이 단계에서는 도서관 목록에서 책을 식별하기 위해 두 필드를 사용합니다. 표준 `HashMap`의 키는 `Eq`와 `Hash`를 모두 구현해야 합니다.

- `bool`에는 가능한 값이 두 개뿐입니다.
- `i32`, `u64`와 같은 정수 타입은 두 트레이트를 모두 지원합니다.
- `String` 키를 사용하는 맵은 `.get()` 호출에서 빌린 `&str`을 받을 수 있습니다.

부동 소수점 타입인 `f32`와 `f64`는 두 트레이트를 모두 구현하지 않습니다. 예를 들어 `NaN` 값은 자기 자신과도 같다고 비교되지 않습니다. `Vec<T>`는 `T`가 두 트레이트를 구현할 때 두 트레이트를 구현하지만, 컬렉션 타입마다 지원 여부를 따로 확인해야 합니다.

이 예제를 `main.rs`로 저장하세요. `#[derive(PartialEq, Eq, Hash)]` 속성은 `BookKey`의 두 필드를 모두 사용해 동등성 및 해싱 구현을 생성합니다. 서로 같은 키는 동일한 해시를 가져야 합니다.

```rust
use std::collections::HashMap;

#[derive(PartialEq, Eq, Hash)]
struct BookKey {
    series: String,
    volume: u32,
}

fn main() {
    let mut catalog = HashMap::new();
    let key = BookKey {
        series: String::from("Rust"),
        volume: 1,
    };
    catalog.insert(key, "Shelf A");

    for volume in [1, 2] {
        let query = BookKey {
            series: String::from("Rust"),
            volume,
        };
        match catalog.get(&query) {
            Some(shelf) => println!("Volume {}: {}", volume, shelf),
            None => println!("Volume {}: not found", volume),
        }
    }
}
```

파일을 컴파일하고 실행하세요.

```bash
rustc main.rs && ./main
```

예상 출력:

```text
Volume 1: Shelf A
Volume 2: not found
```

첫 번째 조회는 저장된 키와 필드가 같은 새 값을 사용합니다. 두 번째 조회에서는 `volume`만 다르므로 `.get()`이 `None`을 반환합니다.
