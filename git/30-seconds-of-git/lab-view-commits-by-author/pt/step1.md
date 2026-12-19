# Visualizar commits por autor

Nesta etapa, você encontrará os dois commits de Hang e salvará os assuntos fora do repositório.

```bash
cd /home/labex/project/git-playground
git --no-pager log --format='%an | %cn | %s'
```

Os campos são autor, responsável pelo commit e assunto. Encontre as duas linhas em que `Hang` escreveu a alteração e `Practice Author` a registrou. O commit inicial tem outro autor.

## Filtrar por autor

```bash
git --no-pager log --author="Hang" --oneline
git --no-pager log --committer="Hang" --oneline
```

Espere duas linhas no primeiro comando e nenhuma no segundo. O filtro de autor corresponde a um padrão na identidade do autor. Um nome comum pode corresponder a várias pessoas; quando necessário, use um padrão mais específico.

## Salvar um relatório

```bash
git log --author='<hang@example[.]com>' --format='%s' > ../hang-subjects.txt
cat ../hang-subjects.txt
```

Os colchetes ao redor do ponto o tratam como literal no padrão. Os sinais de menor e maior limitam a correspondência ao endereço de e-mail. Confira se o assunto mais recente aparece primeiro.

```text
Added file2.txt
Added file1.txt
```
