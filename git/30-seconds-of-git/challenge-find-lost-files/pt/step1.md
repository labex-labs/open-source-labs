# Encontrar arquivos perdidos

Ao trabalhar em um projeto no repositório `git-playground`, você percebeu que alguns arquivos sumiram. Você não sabe quando eles foram excluídos nem como recuperá-los. Sua tarefa é usar o Git para encontrar arquivos e commits perdidos no repositório.

## Tarefas

1. Entre no diretório do repositório e configure o nome e o e-mail que o Git usará nos commits.
2. Crie uma branch chamada `one-branch` e mude para ela. Exclua `file2.txt` e faça um commit com a mensagem "Remove file2".
3. Volte para a branch `master` e exclua a branch `one-branch`.
4. Procure arquivos e commits perdidos.
5. Examine o diretório `.git/lost-found` para ver se algum arquivo foi recuperado.
6. Se encontrar arquivos, examine o conteúdo deles para saber se são os que estavam faltando.

Ao executar `ls .git/lost-found`, você verá o seguinte resultado.

```shell
commit
```
