# Exercício 9.5: Criar um pacote

Nesta etapa, você revisará o pacote como se fosse entregá-lo a um colega. Compare a estrutura de `porty-app/` com as etapas anteriores. Onde `setup.py` e `MANIFEST.in` devem ficar em relação a `porty/`?

```bash
cd ~/project
ls porty-app
ls porty-app/porty
~/project/porty-env/bin/python -c "from importlib.metadata import version; print(version('porty'))"
```

A versão esperada é `0.0.1`. Identifique em `dist/` o arquivo de distribuição que deve ser compartilhado. Também podem existir artefatos de compilação, como `porty.egg-info`.
