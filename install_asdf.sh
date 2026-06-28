#!/bin/bash

#######################################
#	   INSTALADOR DO ASDF         #
# Feito por: Douglas Augusto da Silva #
#######################################

# Link de Instalação do ASDF
link_asdf="https://github.com/asdf-vm/asdf/releases/download/v0.19.0/asdf-v0.19.0-linux-amd64.tar.gz"

# Verifica se o git está instalado, caso não, instala
which git >> /tmp/instalando_asdf_trash.log

if [ $? -eq 0 ]
then
	echo ""
else
	sudo apt install git
	echo "=========================="
	echo " GIT INSTALADO COM SUCESSO"
	echo "=========================="
fi

# Instala o ASDF
which asdf >> /tmp/instalando_asdf_trash.log

if [ $? -eq 0 ]
then
	asdf_version=$(asdf version)
	echo "===================================="
	echo " ASDF já instalado"
	echo " Versão: $asdf_version"
	echo "===================================="
else
	sudo wget "$link_asdf"
	sudo tar -xvzf asdf-v0.19.0-linux-amd64.tar.gz -C /usr/local/bin/
	mkdir -p ~/.asdf/shims
	export PATH="$HOME/.asdf/shims:$PATH"
	source ~/.bashrc
	asdf_version=$(asdf version)
	rm -f ~/Projects/bash_scripts/asdf-v0.19.0-linux-amd64.tar.gz

	echo "========================================"
	echo " ASDF instalado com seucesso"
	echo " Versão: $asdf_version"
	echo "========================================"
fi

# INSTALANDO PLUGINS DAS LINGUAGENS
# - Python
# - JavaScript
# - Java

# Instalando plugin do Python
asdf plugin list | grep python >> /tmp/instalando_asdf_trash.log
if [ $? -eq 0 ]
then
	echo "- Plugin do Python já instalado"
else
	echo "--> Instalando plugin do Python"
	asdf plugin add python https://github.com/asdf-community/asdf-python.git
	echo "- Plugin do Python instalado com sucesso"
fi

# Instaladno JavaScript
asdf plugin list | grep nodejs >> /tmp/instalando_asdf_trash.log 
if [ $? -eq 0 ]
then
	echo "- Pluguin do NodeJs já instalado"
else
	echo "--> Instaladno plugin do NodeJs"
	asdf plugin add nodejs https://github.com/asdf-vm/asdf-nodejs.git
	echo "- Plugin do NodeJs instalado com sucesso"
fi

# Instalando Java
asdf plugin list | grep java >> /tmp/instalando_asdf_trash.log  
if [ $? -eq 0 ]
then
	echo "- Plugin do Java já instalado"
else
	echo "--> Instalando plugin do Java"
	asdf plugin add java https://github.com/halcyon/asdf-java.git
	echo "- Plugin do Java instalado com sucesso"
fi


