# Criando uma distribuição de código-fonte

Nesta etapa, você vai criar o arquivo de código-fonte usando o interpretador Python 3 do laboratório e inspecionar os arquivos que ele contém.

```bash
cd ~/project/porty-app
python3 setup.py sdist
tar -tzf dist/porty-0.0.1.tar.gz
```

Procure `portfolio.csv`, `prices.csv`, `setup.py` e `porty/stock.py` sob o prefixo `porty-0.0.1`. Se algum arquivo CSV estiver faltando, confira seu local e a grafia de `MANIFEST.in` e crie o arquivo de distribuição novamente.
