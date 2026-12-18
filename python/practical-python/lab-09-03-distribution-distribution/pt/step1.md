# Criando o arquivo setup.py

Nesta etapa, você vai preparar um pacote pequeno a partir dos arquivos fornecidos. O exercício usa o fluxo `setup.py` do projeto existente. Use um espaço de trabalho novo. Antes de copiar os arquivos, verifique se já existe um diretório `porty-app`.

```bash
cd ~/project
ls
```

Se você já tiver um projeto com esse nome, preserve-o antes de continuar. Em um espaço de trabalho novo, agrupe os módulos Python em `porty` e mantenha os arquivos de dados no diretório pai.

```bash
mkdir -p porty-app/porty
cp __init__.py fileparse.py follow.py pcost.py portfolio.py report.py stock.py tableformat.py ticker.py typedproperty.py porty-app/porty/
cp portfolio.csv prices.csv README.txt porty-app/
cd porty-app
```

Salve este arquivo como `~/project/porty-app/setup.py`. O localizador de pacotes procura pacotes como `porty` no projeto atual.

```python
# setup.py
import setuptools

setuptools.setup(
    name="porty",
    version="0.0.1",
    author="Your Name",
    author_email="you@example.com",
    description="Practical Python Code",
    packages=setuptools.find_packages(),
)
```
