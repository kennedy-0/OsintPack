# OsintPack

Script em Shell que automatiza a instalação de ferramentas de OSINT (*Open Source Intelligence*) no Debian, no Arch Linux e no Termux.

> 🚧 **Em desenvolvimento**

## Ferramentas instaladas

| Projeto | O que faz | Busca por | Comando | Repositório |
|---|---|---|---|---|
| Sherlock | Procura um nome de usuário em centenas de redes sociais | Usuário | `sherlock usuario` | [sherlock-project/sherlock](https://github.com/sherlock-project/sherlock) |
| Maigret | Monta um relatório sobre um nome de usuário em muitos sites | Usuário | `maigret usuario` | [soxoj/maigret](https://github.com/soxoj/maigret) |
| Ignorant | Verifica se um telefone está cadastrado em alguns sites | Telefone | `ignorant 55 11999999999` | [megadose/ignorant](https://github.com/megadose/ignorant) |
| Holehe | Verifica em quais sites um e-mail está cadastrado | E-mail | `holehe email@exemplo.com` | [megadose/holehe](https://github.com/megadose/holehe) |
| GHunt | Coleta informações públicas de contas Google | E-mail Google | `ghunt email email@gmail.com` | [mxrch/GHunt](https://github.com/mxrch/GHunt) |

## Requisitos

- Debian, Arch Linux (ou derivados) ou Termux
- `git` instalado
- Conexão com a internet

## Instalação

```bash
git clone https://github.com/kennedy-0/OsintPack.git
cd OsintPack
bash Install.sh
```

Escolha o seu sistema no menu:

![Menu do OsintPack para escolher entre Debian, Arch e Termux](img/menu.png)

Ao terminar, feche e abra o terminal para atualizar o PATH.

## Observações

- Os repositórios são clonados na pasta `OsintPackAll`, e as ferramentas são instaladas com `pipx`.
- O GHunt exige login antes do primeiro uso: `ghunt login`.
- O GHunt pode falhar com Python 3.14 ou mais novo.

## Aviso de uso responsável

Use apenas para fins legais, como estudo, pesquisa autorizada ou verificação da sua própria exposição na internet. Respeite a privacidade das pessoas e a LGPD.

## Autor

**Cyber Wanderer** ([@kennedy-0](https://github.com/kennedy-0))

## Licença

Distribuído sob a licença MIT. Veja o arquivo [LICENSE](LICENSE).
