# Instalando seu código

Nesta etapa, você instalará o arquivo de distribuição em um ambiente virtual dedicado. A imagem do laboratório já fornece o pip e as ferramentas de compilação. Use `--without-pip` para pular a instalação inicial do pip e `--system-site-packages` para tornar as ferramentas instaladas no sistema visíveis nesse ambiente. Assim, o ambiente pode acessar os pacotes do sistema.

```bash
cd ~/project/porty-app/dist
python3 -m venv --without-pip --system-site-packages ~/project/porty-env
~/project/porty-env/bin/python -m pip install --no-index --no-build-isolation ./porty-0.0.1.tar.gz
```

A instalação usa o arquivo de distribuição local e as ferramentas de compilação já disponíveis. Confirme que `porty-0.0.1` foi instalado com sucesso. Se o arquivo de distribuição estiver faltando, volte à etapa de criação.
