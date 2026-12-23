# Instalação e configuração inicial do Debian

**Projeto:** Holocron  
**Equipamento:** Lenovo IdeaPad Slim 3 15AHP10  
**MTM:** `83TY000JBO`  
**Sistema:** Debian GNU/Linux 13 (Trixie)  
**Período documentado:** 18 a 20/12/2026

## 1. Preparação

### 1.1 Hardware

| Componente | Identificação |
|---|---|
| Notebook | Lenovo IdeaPad Slim 3 15AHP10 |
| Processador | AMD Ryzen 7 8840HS |
| GPU integrada | AMD Radeon 780M |
| Memória RAM | 16 GB DDR5 5600 MT/s |
| SSD | Micron NVMe MTFDKCD512QGN, 512 GB |
| Wi-Fi | Realtek RTL8852BE (Wi-Fi 6) |
| Tela | 1920 × 1200, 60 Hz |
| Bateria | BYD L24B3PK3, 50 Wh |

Antes da migração, o hardware foi testado no Windows. Os diagnósticos da Lenovo foram aprovados, assim como os testes manuais de Wi-Fi, Bluetooth, USB, teclado, câmera e microfone.

O BIOS foi atualizado da versão `QACN28WW` para `QACN32WW`.

Também foram realizados backups dos arquivos pessoais, projetos, documentos acadêmicos, arquivos do Reaper e relatórios de diagnóstico.

### 1.2 Mídia de instalação

- ISO: `debian-13.6.0-amd64-netinst`
- Pendrive: SanDisk de aproximadamente 62 GB.
- Gerenciador de boot: Ventoy.
- Inicialização: `Boot in normal mode`.

O Secure Boot precisou ser desativado na BIOS para permitir a inicialização do Ventoy, que inicialmente apresentou uma mensagem de segurança.

## 2. Instalação do Debian

Foi realizada uma instalação limpa do Debian, substituindo completamente o Windows. Não foi configurado dual boot.

### 2.1 Configuração do instalador

| Item | Configuração |
|---|---|
| Distribuição | Debian 13 (Trixie) |
| Arquitetura | amd64 |
| Hostname | `holocron` |
| Usuário | `choyos` |
| Idioma do instalador | Inglês |
| Locale | `en_US.UTF-8` |
| Localização | Brasil |
| Fuso horário | `America/Sao_Paulo` |
| Teclado | Português do Brasil (ABNT2) |
| Inicialização | UEFI |
| Tabela de partições | GPT |
| Criptografia | Não utilizar LUKS |
| Gerenciamento de volumes | Não utilizar LVM |
| Particionamento | Guiado, utilizando o disco inteiro |
| `/home` separado | Não |
| Dual boot | Não |

A conta root permaneceu bloqueada para login direto, pois a senha correspondente foi deixada em branco durante a instalação. O usuário `choyos` foi criado para as atividades cotidianas, utilizando `sudo` para operações administrativas.

Foi decidido não utilizar LUKS, priorizando uma inicialização mais simples, sem senha adicional antes do carregamento do sistema.

### 2.2 Particionamento

Foi escolhida a opção de particionamento guiado, utilizando todo o SSD Micron NVMe.

O instalador criou automaticamente as partições necessárias para a inicialização UEFI, o sistema de arquivos raiz e a swap.

Não foi criada uma partição `/home` independente.

### 2.3 Seleção de software

Na etapa *Software selection*, foram desmarcados os ambientes gráficos e os demais serviços opcionais.

Apenas a opção `standard system utilities` permaneceu selecionada.

Não foram instalados inicialmente:

- Debian desktop environment;
- GNOME, KDE, Xfce ou outro ambiente gráfico;
- Web server;
- SSH server;
- Debian Blend.

A configuração do ambiente gráfico foi realizada posteriormente, de maneira incremental.

### 2.4 Repositórios

Foi selecionado um mirror brasileiro, utilizando os repositórios oficiais do Debian. O proxy HTTP foi deixado em branco.

Na primeira inspeção, o arquivo `/etc/apt/sources.list` apresentava entradas para:

- `trixie`;
- `trixie-security`;
- `trixie-updates`.

Os componentes habilitados incluem `main` e `non-free-firmware`. As entradas `deb-src` também estão presentes.

Foi utilizado o formato tradicional `sources.list`; o arquivo `/etc/apt/sources.list.d/debian.sources` não existe nesta instalação.

## 3. Primeira inicialização e verificações

Após a conclusão do instalador, o pendrive foi removido antes da reinicialização.

O sistema iniciou corretamente e apresentou o prompt de login em modo texto. O login com o usuário `choyos` foi realizado com sucesso.

### 3.1 Versão do sistema

O comando `cat /etc/os-release` confirmou:

```text
PRETTY_NAME="Debian GNU/Linux 13 (trixie)"
VERSION_ID="13"
VERSION_CODENAME=trixie
DEBIAN_VERSION_FULL=13.8
```

Embora a mídia utilizada fosse a ISO Debian 13.6.0, o sistema instalado reportou a versão 13.8 após a instalação e atualização dos pacotes durante o processo.

O kernel identificado foi `6.12.122+deb13-amd64`.

### 3.2 Processador, memória e swap

O comando `lscpu` confirmou a arquitetura `x86_64`, o processador AMD Ryzen 7 8840HS, 8 núcleos físicos, 16 CPUs lógicas e suporte à virtualização AMD-V.

O comando `free -h` apresentou aproximadamente 13 GiB de memória disponível e 13 GiB de swap.

A diferença entre os 16 GB físicos e os aproximadamente 13 GiB reportados é esperada, considerando as unidades de medida e a memória reservada pelo hardware.

### 3.3 Particionamento efetivo

A inspeção com `lsblk -o NAME,SIZE,FSTYPE,TYPE,MOUNTPOINTS` apresentou:

```text
NAME        SIZE FSTYPE TYPE MOUNTPOINTS
nvme0n1   476.9G        disk
├─nvme0n1p1 976M vfat   part /boot/efi
├─nvme0n1p2 462.2G ext4 part /
└─nvme0n1p3 13.8G swap part [SWAP]
```

O resultado confirmou a partição EFI, a partição raiz ext4 e a partição swap, sem utilização de LUKS ou LVM.

## 4. Firmware e reconhecimento de hardware

Foram instalados os pacotes de firmware e microcódigo necessários ao hardware do notebook:

- `amd64-microcode`;
- `firmware-amd-graphics`;
- `firmware-realtek`.

O comando `lspci -nnk` identificou os principais dispositivos e seus respectivos drivers:

| Dispositivo | Driver em uso |
|---|---|
| Realtek RTL8852BE | `rtw89_8852be` |
| AMD Radeon 780M | `amdgpu` |
| Micron NVMe | `nvme` |
| Realtek RTS522A Card Reader | `rtsx_pci` |
| AMD USB Controllers | `xhci_hcd` |
| AMD Audio Controllers | `snd_hda_intel` / `snd_pci_ps` |
| AMD CCP/PSP | `ccp` |

A Radeon 780M foi reconhecida e está utilizando o driver `amdgpu`. A aceleração gráfica 3D não foi validada nessa etapa.

## 5. Resolução do problema inicial de Wi-Fi

Após a instalação, o adaptador Wi-Fi não estava funcionando corretamente. A interface `wlp1s0` aparecia desativada, impedindo a conexão com a rede.

Durante a investigação, foi identificado que o dispositivo estava bloqueado por software através do mecanismo `rfkill`, associado aos dispositivos de rádio da plataforma Lenovo.

As ferramentas `iw` e `rfkill` não estavam instaladas inicialmente. A investigação foi realizada diretamente pela interface disponibilizada pelo kernel em `/sys/class/rfkill`.

O bloqueio por software foi removido dos dispositivos correspondentes ao Wi-Fi. Após a liberação:

- A interface Wi-Fi passou a funcionar.
- A conexão com a rede foi estabelecida.
- O acesso à internet foi recuperado.
- O APT passou a conseguir atualizar os índices e instalar pacotes.
- O funcionamento persistiu após reinicialização.

A infraestrutura de rede permaneceu baseada em `ifupdown`, `wpa_supplicant` e `dhcpcd`. Não foi instalado NetworkManager, pois não houve necessidade de substituir a configuração funcional existente.

**Observação:** os índices numéricos dos dispositivos em `/sys/class/rfkill` podem variar entre inicializações. Por isso, a identificação deve ser feita pelos nomes dos dispositivos, e não pela suposição de índices fixos.

Credenciais de redes Wi-Fi não devem ser incluídas nos arquivos versionados do Holocron.

## 6. Configuração do ambiente gráfico: Sway

Foi escolhido e instalado o Sway como compositor Wayland, construindo o ambiente gráfico manualmente em vez de utilizar um desktop completo.

A instalação foi realizada pelo APT:

```bash
sudo apt install sway
```

Foi instalada a versão `1.10.1-2`, juntamente com suas dependências.

### 6.1 Inicialização

O Sway é iniciado manualmente a partir do TTY:

```bash
sway
```

Não foi instalado um display manager. A inicialização da sessão, portanto, é realizada após o login no terminal virtual.

### 6.2 Terminal Foot

O emulador de terminal Foot foi instalado como parte das dependências recomendadas pelo Sway.

O atalho padrão `Super + Enter` abre uma janela do Foot.

O comportamento de tiling foi testado: ao abrir múltiplos terminais, as janelas são organizadas automaticamente.

### 6.3 Configuração pessoal

Foi criada uma cópia pessoal do arquivo de configuração do Sway em:

```text
~/.config/sway/config
```

A configuração pessoal mantém a inclusão dos arquivos disponibilizados pelo Debian, incluindo:

```text
/etc/sway/config.d/50-systemd-user.conf
```

Dessa forma, as configurações pessoais ficam separadas dos arquivos administrados pelo sistema.

### 6.4 Layout do teclado

Foi identificado um problema de layout dentro da sessão Sway: embora o teclado estivesse correto no TTY, algumas teclas apresentavam comportamento correspondente ao padrão americano nas aplicações gráficas.

A correção foi realizada adicionando o seguinte bloco à configuração pessoal:

```text
input type:keyboard {
    xkb_layout br
}
```

Após recarregar a configuração, o layout passou a funcionar corretamente dentro do Sway e de suas aplicações.

## 7. Aplicações instaladas

### 7.1 Mousepad

Foi escolhido o Mousepad como editor gráfico de texto, atendendo à necessidade de editar arquivos de configuração sem introduzir um ambiente de desenvolvimento mais complexo.

Versão instalada: `0.6.3-1`.

### 7.2 Brave

O navegador Brave foi instalado utilizando seu repositório APT oficial.

Durante o procedimento, também foi necessário instalar o `curl`, que não estava disponível inicialmente.

O navegador foi iniciado com sucesso e passou a ser utilizado na sessão Sway.

## 8. Bateria e controle de brilho

### 8.1 Reconhecimento da bateria

O kernel reconhece a bateria através da interface:

```text
/sys/class/power_supply/BAT0
```

A leitura das informações apresentou os seguintes valores:

| Indicador | Valor |
|---|---:|
| Capacidade de projeto | 50.000 mWh |
| Capacidade de carga completa | 53.170 mWh |
| Energia atual | 47.690 mWh |
| Carga indicada | 89% |
| Ciclos registrados | 2 |
| Fabricante | BYD |
| Modelo | L24B3PK3 |

A bateria foi reconhecida corretamente pelo sistema.

### 8.2 Controle de brilho

O dispositivo de backlight identificado foi:

```text
amdgpu_bl0
```

Foi instalado o pacote:

```bash
sudo apt install brightnessctl
```

O comando `brightnessctl` permite consultar e alterar o brilho sem precisar utilizar `sudo`.

Os seguintes comandos foram testados:

```bash
brightnessctl info
brightnessctl set 5%+
brightnessctl set 5%-
```

Também foram testadas as teclas físicas de brilho do notebook (`Fn + F5` e `Fn + F6`), que funcionaram corretamente dentro do Sway.

Os atalhos já estavam previstos na configuração padrão do Sway, portanto não foi necessário modificá-los.

## 9. Barra de status

Foram consideradas três alternativas para a barra de status:

- Swaybar: barra nativa do Sway.
- Swaybar com `i3status`: barra nativa utilizando um programa externo para fornecer informações do sistema.
- Waybar: barra independente, com maior capacidade de personalização e módulos adicionais.

Foi decidido manter a Swaybar padrão neste primeiro momento, priorizando uma interface simples e funcional. Não foram realizadas personalizações visuais nessa etapa.

---

**Resultado da etapa:** instalação limpa do Debian 13 concluída, com o sistema inicializando corretamente. O Wi-Fi foi recuperado, o Sway e suas aplicações iniciais foram configurados, e o teclado, a bateria e o controle de brilho foram validados.



## Clipboard persistence

### wl-clip-persist

Utilizado para manter o conteúdo atual do clipboard disponível mesmo após o fechamento da aplicação de origem.

**Instalação**

O projeto é instalado via Cargo, utilizando o repositório oficial:

```bash
sudo apt install cargo rustc

cargo install --git https://github.com/Linus789/wl-clip-persist --locked
```

**Configuração**

Adicionado ao arquivo `~/.config/sway/config`:

```ini
exec $HOME/.cargo/bin/wl-clip-persist --clipboard regular
```

O processo é iniciado automaticamente junto com o Sway.

**Funcionamento**

- Mantém o conteúdo atual do clipboard disponível após o fechamento da aplicação de origem.
- Funciona em conjunto com os atalhos convencionais `Ctrl+C` e `Ctrl+V`.
- Não mantém histórico de cópias.
- A persistência ocorre em memória e não sobrevive ao encerramento da sessão.

**Teste realizado**

Copiar um texto no Mousepad, fechar a aplicação e colar o conteúdo em outro aplicativo. Funcionamento validado.