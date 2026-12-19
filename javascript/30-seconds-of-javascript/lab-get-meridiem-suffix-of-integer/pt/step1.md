# Converter uma hora inteira para o formato de 12 horas em JavaScript

Nesta etapa, você vai formatar horas inteiras com `am` e `pm`. A meia-noite deve aparecer como `12am` e o meio-dia como `12pm`. Pense em qual desses resultados também se aplica a `24`.

## Normalizar a hora

No terminal, crie o arquivo `example.js` do exercício. A função espera um inteiro seguro que representa o número de horas a partir da meia-noite.

```bash
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
cat > example.js <<'JS'
const getMeridiemSuffixOfInteger = (num) => {
  const hour = ((num % 24) + 24) % 24;
  const suffix = hour < 12 ? "am" : "pm";
  return (hour % 12 || 12) + suffix;
};

module.exports = getMeridiemSuffixOfInteger;
JS
```

Em JavaScript, o operador de resto pode produzir um resultado negativo quando a entrada é negativa. Somar `24` e calcular o resto novamente coloca a hora no intervalo de `0` a `23`. A expressão `hour % 12` resulta em zero à meia-noite e ao meio-dia. A alternativa `|| 12` exibe doze nos dois casos.

## Verificar a virada do dia

```bash
node - <<'JS'
const formatHour = require('./example.js');
for (const n of [-1, 0, 11, 12, 13, 24, 25]) {
  console.log(n, formatHour(n));
}
JS
```

Compare cada entrada com o respectivo resultado.

```text
-1 11pm
0 12am
11 11am
12 12pm
13 1pm
24 12am
25 1am
```

Uma hora antes da meia-noite corresponde a `11pm` do dia anterior. A entrada `25` representa uma hora após a meia-noite seguinte, por isso o sufixo é `am`. A função formata apenas a hora, sem conservar a data ou o fuso horário.
