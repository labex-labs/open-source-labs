# Encontrar arquivos perdidos

Ao trabalhar em um projeto no repositório `git-playground`, você percebeu que alguns arquivos sumiram. Você não sabe quando eles foram excluídos nem como recuperá-los. Sua tarefa é usar o Git para encontrar arquivos e commits perdidos no repositório.

1. Clone o repositório `git-playground`.

```shell
git clone https://github.com/labex-labs/git-playground.git
```

2. Entre no diretório do repositório e configure o nome e o e-mail que o Git usará nos commits.

```shell
cd git-playground
git config --global user.name "your-username"
git config --global user.email "your-email"
```

3. Crie uma branch chamada `one-branch` e mude para ela. Exclua `file2.txt` e faça um commit com a mensagem "Remove file2".

```shell
git checkout -b one-branch
git rm file2.txt
git commit -m "Remove file2"
```

4. Volte para a branch `master` e exclua a branch `one-branch`.

```shell
git checkout master
git branch -D one-branch
```

5. Execute `git fsck --lost-found` para encontrar arquivos e commits perdidos.

```shell
git fsck --lost-found
```

6. Examine o diretório `.git/lost-found` para ver se algum arquivo foi recuperado.

```shell
ls .git/lost-found
```

7. Se encontrar arquivos, examine o conteúdo deles para saber se são os que estavam faltando.

Ao executar `ls .git/lost-found`, você verá o seguinte resultado.

```shell
commit
```
