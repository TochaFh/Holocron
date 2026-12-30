# Holocron

Documentação, controle de versão e acompanhamento da configuração da minha workstation pessoal.

O projeto reúne informações sobre o hardware, o sistema operacional, os programas instalados e as configurações do ambiente. A ideia é manter um registro organizado das decisões e modificações realizadas, facilitando a manutenção e a compreensão do sistema ao longo do tempo.

## Sistema atual

| Componente | Configuração |
|---|---|
| Computador | Lenovo IdeaPad Slim 3 15AHP10 |
| Processador | AMD Ryzen 7 8840HS |
| Gráficos | AMD Radeon 780M |
| Memória | 16 GB DDR5 |
| Armazenamento | SSD NVMe de 512 GB |
| Sistema operacional | Debian GNU/Linux 13 (Trixie) |
| Ambiente gráfico | Sway (Wayland) |
| Terminal | Foot |

## Estrutura do repositório

- `docs/`: instalação, configuração e solução de problemas.
- `hardware/`: especificações e diagnósticos do computador.
- `logs/`: relatórios e registros de diagnóstico.
- `dotfiles/`: arquivos de configuração pessoais.
- `packages/`: registros de programas e pacotes instalados.
- `scripts/`: scripts auxiliares do projeto.

## Documentação

- [Instalação e configuração inicial do Debian](docs/installation.md)
- [Diagnóstico e solução de problemas](docs/troubleshooting.md)
- [Informações e diagnósticos do Lenovo IdeaPad Slim 3](hardware/lenovo-ideapad-slim-3.md)

## Próximos objetivos

- Wi-Fi helper
- VSCode
- Configurar ambiente de desenvolvimento em Rust
- Definir estrutura de repos para sub projetos do Holocron
- Monitor de bateria (em Rust)
- Gerenciador de Temas de Cores (em Python provavelmente)
- Wallpaper / Colors cycler (script em Rust ou Python)
- Font change helper (script em Python provavelmente)
- Gerenciador de Clipboard (em Rust)
- Som / Áudio
- Bluetooth

