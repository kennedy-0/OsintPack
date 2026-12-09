#menu de selecao
menu() {
    echo "[1] Debian
[2] Arch
[3] Termux"
}

echo "=======Osint Pack======="
echo "Qual seu Sistema?"
menu

# o que vai fazer com a escolha do usuario
Debian() {
    mkdir -p OsintPackAll #criar pasta
    echo "Instalando no Debian..."
    sudo apt update && sudo apt upgrade -y
    sudo apt install pipx
    pipx ensurepath
    cd OsintPackAll
    git clone https://github.com/sherlock-project/sherlock.git
    cd sherlock
    pipx install sherlock-project
}

arch() {
    sudo su
    echo "Instalando no Arch..."
    # Aqui você pode adicionar os comandos específicos para instalar no Arch
}

termux() {
    echo "Instalando no Termux..."
    # Aqui você pode adicionar os comandos específicos para instalar no Termux
}


read -p "Escolha: " opcao
case $opcao in
    1) Debian ;;
    2) arch ;;
    3) termux ;;
    *) echo "Opção inválida" ;;
esac



