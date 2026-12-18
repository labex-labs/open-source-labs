# Introducción

En este laboratorio, exploraremos el poderoso sistema de macros que ofrece Rust, que permite la metaprogramación mediante la expansión de macros en árboles de sintaxis abstracta. La macro `macro_rules!` se utiliza para crear macros, y se distinguen de las funciones por su terminación con un signo de exclamación `!`. Las macros son útiles para evitar la repetición de código, crear lenguajes de dominio específicos y definir interfaces variádicas para funciones que pueden tomar un número variable de argumentos.

> **Nota:** Si el laboratorio no especifica un nombre de archivo, puede utilizar cualquier nombre de archivo que desee. Por ejemplo, puede utilizar `main.rs`, compilar y ejecutarlo con `rustc main.rs && ./main`.
