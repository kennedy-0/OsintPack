#!/bin/bash
VERDE='\e[1;32m'
AMARELO='\e[1;33m'
ROXO='\e[1;35m'
RESET='\e[0m'

#menu de selecao
menu() {
    echo -e "${VERDE}[1] Debian
${VERDE}[2] Arch
${VERDE}[3] Termux${RESET}"
}
echo -e "${ROXO}=======OsintPack=======${RESET}"
echo -e "${AMARELO}Autor: Cyber Wanderer${RESET}"
echo -e "${AMARELO}GitHub: https://github.com/kennedy-0${RESET}"
echo -e "${VERMELHO}Qual seu Sistema?${RESET}"

menu
install(){
    cd OsintPackAll
    git clone https://github.com/sherlock-project/sherlock.git
    cd sherlock
    pipx install sherlock-project
    cd ..
    git clone https://github.com/soxoj/maigret
    cd maigret
    pipx install maigret
    cd ..
    git clone https://github.com/megadose/ignorant.git
    cd ignorant
    pipx install ignorant
    cd ..
    git clone https://github.com/megadose/holehe.git
    cd holehe
    pipx install holehe
    cd ..
    git clone https://github.com/mxrch/GHunt.git
    cd GHunt
    env CFLAGS="-Wno-error=incompatible-pointer-types" pipx install ghunt --force
    cd ..
    echo -e "${VERDE}Instalação concluída!${RESET}"
}
# o que o usuário escolhe
Debian() {
    mkdir -p OsintPackAll #criar pasta
    echo -e "${ROXO}Instalando no Debian...${RESET}"
    sudo apt update && sudo apt upgrade -y
    sudo apt install pipx && sudo apt install python3-pip -y
    pipx ensurepath
    install
}
arch() {
    mkdir -p OsintPackAll #criar pasta
    sudo pacman -Syu --noconfirm
    sudo pacman -S --needed --noconfirm python-pipx python-pip
    pipx ensurepath
    install
}
termux() {
    echo -e "${ROXO}Instalando no Termux...${RESET}"
    pkg update -y && pkg upgrade -y
    pkg install -y python python-pip
    pip install pipx
    pipx ensurepath
    install
}
read -p "Escolha: " opcao
case $opcao in
    1) Debian ;;
    2) arch ;;
    3) termux ;;
    *) echo -e "${VERMELHO}Opção inválida${RESET}" ;;
esac
