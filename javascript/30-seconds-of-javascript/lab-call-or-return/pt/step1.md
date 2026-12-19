# Chamar uma função ou retornar um valor em JavaScript

Nesta etapa, você vai criar uma função auxiliar que aceita uma função ou um valor simples. Pense na diferença entre uma função que retorna `1` e o próprio número `1`.

## Tratar os dois tipos de entrada

No terminal, crie o arquivo `example.js` do exercício.

```bash
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
cat > example.js <<'JS'
const callOrReturn = (fn, ...args) =>
  typeof fn === "function" ? fn(...args) : fn;

module.exports = callOrReturn;
JS
```

O parâmetro rest `...args` reúne todos os argumentos após o primeiro. Quando `fn` é uma função comum que pode ser chamada, a sintaxe de espalhamento passa esses argumentos a ela na ordem recebida. A função auxiliar retorna o resultado da chamada. Nos demais casos, ela retorna o valor original e ignora os argumentos adicionais. Use funções comuns neste exercício. O construtor de uma classe também tem o tipo `"function"`, mas não pode ser chamado dessa forma sem `new`.

## Comparar os resultados

```bash
node - <<'JS'
const callOrReturn = require('./example.js');
console.log(callOrReturn((x) => x + 1, 1));
console.log(callOrReturn(1, 1));
console.log(callOrReturn((a, b) => a - b, 7, 3));
console.log(callOrReturn(false, 1));
JS
```

Confira se aparecem `2`, `1`, `4` e `false`, nessa ordem. A primeira chamada incrementa a entrada. A segunda apenas retorna o número. A terceira verifica a ordem de dois argumentos. A última mostra que o valor falso é preservado.
