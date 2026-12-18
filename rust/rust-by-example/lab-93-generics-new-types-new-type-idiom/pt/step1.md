# Padrão newtype

O padrão `newtype` oferece garantias em tempo de compilação de que o tipo de valor correto será fornecido a um programa.

Por exemplo, uma função que verifica se a idade está dentro da faixa permitida, expressa em anos, _deve_ receber um valor do tipo `Years`.

```rust
struct Years(i64);

struct Days(i64);

impl Years {
    pub fn to_days(&self) -> Days {
        Days(self.0 * 365)
    }
}


impl Days {
    /// truncates partial years
    pub fn to_years(&self) -> Years {
        Years(self.0 / 365)
    }
}

fn old_enough(age: &Years) -> bool {
    age.0 >= 18
}

fn main() {
    let age = Years(5);
    let age_days = age.to_days();
    println!("Old enough {}", old_enough(&age));
    println!("Old enough {}", old_enough(&age_days.to_years()));
    // println!("Old enough {}", old_enough(&age_days));
}
```

Descomente a última instrução de impressão para observar que o valor fornecido precisa ser do tipo `Years`.

Para obter o valor do `newtype` como tipo base, você pode usar a sintaxe de tupla ou de desestruturação, como neste exemplo:

```rust
struct Years(i64);

fn main() {
    let years = Years(42);
    let years_as_primitive_1: i64 = years.0; // Tuple
    let Years(years_as_primitive_2) = years; // Destructuring
}
```
