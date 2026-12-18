# 입력 매개변수로서의 클로저

이 단계에서는 세 클로저를 각각 호출하는 함수에 맞춰 전달합니다. 제네릭 매개변수 `F`는 여러 구체적인 클로저 타입을 나타낼 수 있습니다. 트레이트 바운드는 함수가 클로저를 어떤 방식으로 호출할 수 있는지 지정합니다.

- `Fn`은 공유 참조를 통해 호출할 수 있습니다. 첫 번째 클로저는 문자열을 소유하지만 읽기만 하므로 호출자가 여러 번 실행할 수 있습니다.
- `FnMut`은 가변 참조를 통해 호출할 수 있습니다. 두 번째 클로저는 캡처한 카운터를 증가시키므로 호출자에게 클로저에 대한 가변 접근이 필요합니다.
- `FnOnce`는 클로저를 소비하는 호출을 허용합니다. 세 번째 클로저는 캡처한 문자열을 `drop`에 전달해 밖으로 이동시킵니다.

모든 클로저는 `FnOnce`를 구현합니다. `Fn`을 구현하는 클로저는 `FnMut`도 구현합니다. 필요한 호출을 허용하는 바운드를 선택하세요. 인수를 한 번만 호출하는 함수라면 `FnOnce`가 가장 다양한 클로저를 받을 수 있습니다.

다음 프로그램을 `main.rs`로 저장합니다.

```rust
fn apply_to_3<F: Fn(i32) -> i32>(f: &F) -> i32 {
    f(3)
}

fn call_twice<F: FnMut()>(mut f: F) {
    f();
    f();
}

fn call_once<F: FnOnce()>(f: F) {
    f();
}

fn main() {
    let label = String::from("Input");
    let double = move |x| {
        println!("{}: {}", label, x);
        2 * x
    };
    println!("Result: {}", apply_to_3(&double));
    println!("Again: {}", apply_to_3(&double));

    let mut count = 0;
    call_twice(|| count += 1);
    println!("Count: {}", count);

    let farewell = String::from("Goodbye");
    call_once(|| {
        println!("{}", farewell);
        drop(farewell);
    });
}
```

파일을 컴파일하고 실행합니다.

```bash
rustc main.rs && ./main
```

예상 출력:

```text
Input: 3
Result: 6
Input: 3
Again: 6
Count: 2
Goodbye
```

클로저를 만들 때 `move`가 `label`의 소유권을 `double`로 옮깁니다. 각 호출에서는 출력할 때 해당 문자열을 빌립니다. 따라서 클로저는 계속 `Fn`을 구현합니다. 마지막 클로저는 호출 중에 `farewell`을 소비하므로 다시 호출할 수 없습니다.
