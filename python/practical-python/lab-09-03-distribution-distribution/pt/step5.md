# Comentário

Nesta etapa, você verificará a cópia instalada fora da árvore de código-fonte. Caso contrário, o Python poderá encontrar primeiro a pasta local.

```bash
cd ~/project
~/project/porty-env/bin/python -c "import porty.stock; print(porty.stock.__file__)"
```

Procure um caminho dentro de `porty-env` que termine em `porty/stock.py`. Este exemplo usa somente Python puro. Dependências adicionais e extensões compiladas podem exigir outras ferramentas de compilação.
