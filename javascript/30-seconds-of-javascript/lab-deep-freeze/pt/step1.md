# Congelar profundamente objetos JavaScript e arrays aninhados

Nesta etapa, você vai testar se congelar um array também protege outro array dentro dele. Uma chamada a `Object.freeze()` congela apenas o argumento recebido. O array aninhado é um objeto separado.

## Percorrer cada objeto aninhado

Use o terminal para criar o arquivo de exercício `example.js`. Trabalhe com objetos de dados comuns e arrays cujos valores aninhados estejam armazenados em chaves de string enumeráveis.

```bash
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
cat > example.js <<'JS'
function deepFreeze(value, seen = new WeakSet()) {
  if (value === null || typeof value !== "object" || seen.has(value)) {
    return value;
  }
  seen.add(value);
  for (const key of Object.keys(value)) {
    deepFreeze(value[key], seen);
  }
  return Object.freeze(value);
}

module.exports = deepFreeze;
JS
```

A primeira verificação ignora `null` e valores primitivos. O `WeakSet` registra cada objeto antes de percorrer seus elementos filhos, impedindo que uma referência circular faça a função visitar o mesmo objeto indefinidamente. O laço percorre as chaves de string próprias e enumeráveis retornadas por `Object.keys()`. Valores aninhados em símbolos ou em chaves não enumeráveis ficam fora deste exemplo.

## Testar os dois níveis em modo estrito

Execute o comando a seguir. A primeira linha do programa JavaScript ativa o modo estrito. Cada atribuição tem seu próprio tratamento de erro, para que o segundo teste ainda seja executado após a falha do primeiro.

```bash
node - <<'JS'
"use strict";
const deepFreeze = require("./example.js");
const val = deepFreeze([1, [2, 3]]);
try { val[0] = 3; } catch (error) { console.log(error.name); }
try { val[1][0] = 4; } catch (error) { console.log(error.name); }
console.log(JSON.stringify(val));
JS
```

O resultado deve mostrar duas atribuições rejeitadas e, em seguida, o array sem alterações.

```text
TypeError
TypeError
[1,[2,3]]
```

O primeiro `TypeError` corresponde ao array externo. O segundo confirma que o array aninhado também foi congelado. Sem o modo estrito, essas tentativas de escrita podem falhar sem gerar uma mensagem de erro.
