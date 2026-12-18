# 备用/自定义键类型

在本步骤中，你将使用两个字段来标识图书馆目录中的一本书。标准 `HashMap` 的键需要同时实现 `Eq` 和 `Hash`。

- `bool` 只有两种可能的值。
- `i32` 和 `u64` 等整数类型同时支持这两个 trait。
- 以 `String` 为键的映射可以在调用 `.get()` 时接收借用的 `&str`。

浮点类型 `f32` 和 `f64` 均未实现这两个 trait。例如，NaN 值与自身比较也不相等。只要 `T` 实现了这两个 trait，`Vec<T>` 也会实现它们；不过，应针对每种集合类型分别确认。

将以下示例保存为 `main.rs`。属性 `#[derive(PartialEq, Eq, Hash)]` 会生成相等性和哈希实现，并使用 `BookKey` 的两个字段。图书的丛书名 `series` 和卷号 `volume` 共同组成键；查找时，两个字段必须同时相同才会匹配。相等的键必须具有相同的哈希值。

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

编译并运行该文件。

```bash
rustc main.rs && ./main
```

预期输出：

```text
Volume 1: Shelf A
Volume 2: not found
```

第一次查询创建了一个新值，但其字段与已存入的键相同。第二次查询只更改了 `volume`，因此 `.get()` 会返回 `None`。
