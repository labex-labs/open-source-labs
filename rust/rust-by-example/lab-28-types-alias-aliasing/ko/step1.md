# 별칭

`type` 문을 사용하면 기존 타입에 새 이름을 지정할 수 있습니다. 타입 이름은 `UpperCamelCase`를 따라야 하며, 그렇지 않으면 컴파일러가 경고를 표시합니다. `usize`, `f32` 등 기본 타입은 이 규칙의 예외입니다.

```rust
// `NanoSecond`, `Inch`, and `U64` are new names for `u64`.
type NanoSecond = u64;
type Inch = u64;
type U64 = u64;

fn main() {
    // `NanoSecond` = `Inch` = `U64` = `u64`.
    let nanoseconds: NanoSecond = 5 as U64;
    let inches: Inch = 2 as U64;

    // Note that type aliases *don't* provide any extra type safety, because
    // aliases are *not* new types
    println!("{} nanoseconds + {} inches = {} unit?",
             nanoseconds,
             inches,
             nanoseconds + inches);
}
```

타입 별칭은 기존 타입의 다른 이름일 뿐 별도의 타입을 만들지 않으므로 추가적인 타입 안전성을 제공하지 않습니다. 반면 newtype은 새 타입을 정의하므로 별도의 타입 정체성을 가집니다.

별칭의 주된 용도는 반복되는 표기를 줄이는 것입니다. 예를 들어 `io::Result<T>` 타입은 `Result<T, io::Error>` 타입의 별칭입니다.
