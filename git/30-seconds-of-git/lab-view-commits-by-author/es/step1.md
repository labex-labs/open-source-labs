# Ver commits por autor

En este paso, encontrarás los dos commits de Hang y guardarás sus asuntos fuera del repositorio.

```bash
cd /home/labex/project/git-playground
git --no-pager log --format='%an | %cn | %s'
```

Los campos corresponden al autor, al responsable del registro del commit y al asunto. Busca las dos filas en las que `Hang` escribió el cambio, pero `Practice Author` lo registró. El commit inicial tiene otro autor.

## Filtrar por autor

```bash
git --no-pager log --author="Hang" --oneline
git --no-pager log --committer="Hang" --oneline
```

El primer comando debe mostrar dos líneas y el segundo ninguna. El filtro de autor busca un patrón en la identidad del autor. Un nombre común puede coincidir con varias personas; cuando haga falta, usa un patrón más específico.

## Guardar un informe

```bash
git log --author='<hang@example[.]com>' --format='%s' > ../hang-subjects.txt
cat ../hang-subjects.txt
```

Los corchetes alrededor del punto hacen que se interprete literalmente en el patrón. Los signos angulares limitan la coincidencia a la dirección de correo electrónico. Comprueba que el asunto más reciente aparezca primero.

```text
Added file2.txt
Added file1.txt
```
