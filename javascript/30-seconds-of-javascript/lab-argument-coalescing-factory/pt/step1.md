# Encontrar o primeiro argumento que satisfaz uma condição em JavaScript

Nesta etapa, você vai criar uma função que ignora valores ausentes, strings vazias e `NaN`. Ela também deve ignorar `0` ou `false`? Neste exercício, ambos são válidos.

## Criar uma função a partir de um predicado

Use o terminal para criar o arquivo `example.js` do exercício.

```bash
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
cat > example.js <<'JS'
const coalesceFactory =
  (validator) =>
  (...args) =>
    args.find(validator);

module.exports = coalesceFactory;
JS
```

A função externa recebe o predicado e retorna outra função. Por meio de uma closure, a função retornada mantém o acesso a `validator`. Seu parâmetro rest reúne os argumentos em um array. O método `find` retorna o primeiro elemento para o qual o predicado produz um resultado avaliado como verdadeiro. Se nenhum elemento satisfizer a condição, ele retorna `undefined`.

## Escolher os valores a ignorar

```bash
node - <<'JS'
const coalesceFactory = require('./example.js');
const customCoalesce = coalesceFactory(
  (v) => ![null, undefined, "", NaN].includes(v)
);
console.log(customCoalesce(undefined, null, NaN, "", "Waldo"));
console.log(customCoalesce(null, 0, 7));
console.log(customCoalesce("", false, true));
console.log(customCoalesce(null, NaN));
JS
```

Espere ver `Waldo`, `0`, `false` e `undefined`, um por linha. O método `includes` consegue reconhecer `NaN`. O predicado rejeita apenas os valores da lista especificada. Testar diretamente o valor lógico do argumento descartaria por engano o segundo e o terceiro resultados.
