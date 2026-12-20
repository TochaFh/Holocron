# Holocron — Relatório de instalação e configuração inicial do Debian

**Projeto:** Holocron  
**Equipamento:** Lenovo IdeaPad Slim 3 15AHP10  
**Sistema:** Debian GNU/Linux 13 (Trixie)  
**Data do registro:** 20/12/2026  
**Objetivo:** documentar a instalação do Debian e as primeiras etapas de configuração do ambiente de trabalho.

## 1. Instalação do Debian

Foi realizada uma instalação limpa do Debian no notebook, substituindo completamente o Windows. Não foi configurado dual boot.

### 1.1 Configuração da instalação

- Distribuição: Debian GNU/Linux 13 (Trixie).
- Imagem utilizada: `debian-13.6.0-amd64-netinst`.
- Arquitetura: amd64.
- Hostname: `holocron`.
- Usuário: `choyos`.
- Ambiente gráfico: não instalado inicialmente; configuração posterior realizada manualmente.
- Sistema de arquivos: ext4.
- Particionamento: UEFI/GPT, utilizando o disco inteiro.
- Criptografia: não utilizada.
- LVM: não utilizado.

O disco foi particionado da seguinte forma:

| Partição | Tamanho aproximado | Utilização |
|---|---:|---|
| EFI | 976 MB | `/boot/efi` |
| Sistema | 462,2 GB | `/` |
| Swap | 13,8 GB | Área de troca |

O SSD NVMe possui aproximadamente 476,9 GB de capacidade reportada pelo sistema.

### 1.2 Sistema instalado

- Kernel: `6.12.122+deb13-amd64`.
- Memória RAM reconhecida: aproximadamente 13 GiB.
- Swap reconhecida: aproximadamente 13 GiB.
- Repositórios APT configurados para Debian Trixie, incluindo `main`, `non-free-firmware`, atualizações e repositório de segurança.

A instalação foi concluída e o sistema inicializa normalmente.

## 2. Firmware e reconhecimento de hardware

Foram instalados os pacotes de firmware e microcódigo necessários para o hardware do notebook:

- `amd64-microcode`
- `firmware-amd-graphics`
- `firmware-realtek`

O sistema reconhece os principais componentes:

- Processador AMD Ryzen 7 8840HS.
- GPU integrada AMD Radeon 780M, utilizando o driver `amdgpu`.
- Adaptador Wi-Fi Realtek RTL8852BE, utilizando o driver `rtw89_8852be`.
- SSD NVMe.
- Controladores USB e demais dispositivos identificados pelo kernel.

## 3. Resolução do problema inicial de Wi-Fi

Após a instalação, o adaptador Wi-Fi não estava funcionando corretamente. A interface `wlp1s0` aparecia desativada, impedindo a conexão com a rede.

Durante a investigação, foi identificado que o dispositivo estava bloqueado por software através do mecanismo `rfkill`, associado aos dispositivos de rádio da plataforma Lenovo.

O bloqueio foi removido através da interface disponibilizada pelo kernel em `/sys/class/rfkill`.

Após a liberação do dispositivo:

- A interface Wi-Fi passou a funcionar.
- A conexão com a rede foi estabelecida.
- O acesso à internet foi recuperado.
- O APT passou a conseguir atualizar os índices e instalar pacotes.
- O funcionamento persistiu após reinicialização.

A configuração atual mantém a infraestrutura de rede baseada em `ifupdown`, `wpa_supplicant` e `dhcpcd`. Não foi instalado NetworkManager, pois não houve necessidade de substituir a configuração funcional existente.

**Observação de segurança:** credenciais de redes Wi-Fi não devem ser incluídas nos arquivos versionados do Holocron.

## 4. Ambiente gráfico: Sway

Foi escolhido e instalado o Sway como compositor Wayland, substituindo a ideia inicial de utilizar um ambiente desktop completo.

A instalação foi realizada através do APT:

```bash
sudo apt install sway
```

Foi instalada a versão `1.10.1-2`, juntamente com suas dependências.

### 4.1 Inicialização

O Sway é iniciado manualmente a partir do TTY, utilizando:

```bash
sway
```

Não foi instalado um display manager. Portanto, o procedimento atual de inicialização consiste em entrar na sessão pelo terminal virtual e iniciar o Sway manualmente.

### 4.2 Terminal

O emulador de terminal Foot foi instalado como parte das dependências recomendadas pelo Sway.

O atalho padrão `Super + Enter` abre uma janela do Foot.

O comportamento de tiling foi testado: ao abrir múltiplos terminais, as janelas são organizadas automaticamente.

### 4.3 Configuração pessoal

Foi criada uma cópia pessoal do arquivo de configuração do Sway em:

```text
~/.config/sway/config
```

A configuração pessoal mantém a inclusão dos arquivos de configuração disponibilizados pelo Debian, incluindo:

```text
/etc/sway/config.d/50-systemd-user.conf
```

A intenção é manter as configurações pessoais separadas dos arquivos administrados pelo sistema.

### 4.4 Teclado

Foi identificado um problema de layout do teclado dentro da sessão Sway: embora o layout estivesse correto no TTY, algumas teclas apresentavam comportamento correspondente ao padrão americano nas aplicações gráficas.

A correção foi realizada adicionando o seguinte bloco à configuração pessoal:

```text
input type:keyboard {
    xkb_layout br
}
```

Após recarregar a configuração, o layout passou a funcionar corretamente dentro do Sway.

## 5. Aplicações instaladas

### 5.1 Mousepad

Foi escolhido o Mousepad como editor gráfico de texto.

A escolha atende à necessidade atual de editar arquivos de configuração sem introduzir um ambiente de desenvolvimento mais complexo.

Versão instalada: `0.6.3-1`.

### 5.2 Brave

O navegador Brave foi instalado utilizando seu repositório APT oficial.

Durante o procedimento, também foi necessário instalar o `curl`, que não estava disponível inicialmente.

O navegador foi iniciado com sucesso e já está sendo utilizado na sessão Sway.

## 6. Bateria e controle de brilho

Esta etapa começou a ser trabalhada para garantir que os recursos básicos de gerenciamento energético estejam acessíveis no ambiente gráfico.

### 6.1 Reconhecimento da bateria

O kernel reconhece a bateria através da interface:

```text
/sys/class/power_supply/BAT0
```

A leitura das informações da bateria apresentou:

| Indicador | Valor |
|---|---:|
| Capacidade de projeto | 50.000 mWh |
| Capacidade de carga completa | 53.170 mWh |
| Energia atual | 47.690 mWh |
| Carga indicada | 89% |
| Ciclos registrados | 2 |
| Fabricante | BYD |
| Modelo | L24B3PK3 |

A bateria está sendo reconhecida corretamente pelo sistema.

### 6.2 Controle de brilho

O dispositivo de backlight identificado foi:

```text
amdgpu_bl0
```

Foi instalado o pacote:

```bash
sudo apt install brightnessctl
```

O comando `brightnessctl` permite consultar e alterar o brilho sem precisar utilizar `sudo`.

O controle foi testado com sucesso:

```bash
brightnessctl info
brightnessctl set 5%+
brightnessctl set 5%-
```

Também foram testadas as teclas físicas de brilho do notebook (`Fn + F5` e `Fn + F6`), que funcionaram corretamente dentro do Sway.

Os atalhos já estavam previstos na configuração padrão do Sway, portanto não foi necessário modificá-los.

### 6.3 Estado atual

O reconhecimento da bateria e o controle de brilho estão funcionando.

Entretanto, ainda não foi configurada uma maneira conveniente de visualizar o percentual da bateria diretamente na interface gráfica.

A próxima etapa será utilizar a barra padrão do Sway (Swaybar) e realizar a alteração mínima necessária para exibir o estado da bateria, preservando a configuração simples e funcional.

## 7. Barra de status e personalização visual

Foi iniciada uma discussão sobre as possibilidades de personalização da interface.

Foram consideradas três alternativas:

- Swaybar: barra nativa do Sway.
- Swaybar com `i3status`: barra nativa utilizando um programa externo para fornecer informações do sistema.
- Waybar: barra independente, com maior capacidade de personalização e módulos adicionais.

A preferência atual é por uma interface informativa, equilibrando funcionalidade e aparência.

Apesar das possibilidades apresentadas, foi decidido manter a Swaybar padrão neste primeiro momento.

A prioridade é adicionar somente as informações realmente necessárias, começando pelo percentual da bateria.

A personalização visual mais elaborada, incluindo temas e gerenciamento centralizado de cores, ficará para uma etapa futura.

## 8. Estado atual do projeto

| Componente | Situação |
|---|---|
| Debian 13 | Instalado e funcional |
| Firmware AMD e Realtek | Instalado |
| Wi-Fi | Funcionando |
| Sway | Instalado e funcional |
| Foot | Instalado e funcional |
| Layout do teclado | Corrigido no Sway |
| Mousepad | Instalado |
| Brave | Instalado e funcional |
| Bateria | Reconhecida |
| Controle de brilho | Funcionando |
| Swaybar | Em uso, ainda sem percentual da bateria |
| Git | Ainda não instalado |
| Repositório Holocron | Ainda não clonado neste sistema |
| Zsh | Pendente |
| Starship | Pendente |
| Waybar | Não instalado; decisão adiada |
| Gerenciador de temas | Ideia futura, sem implementação |

## 9. Próximas etapas

A configuração continuará priorizando funcionalidades básicas, mudanças incrementais e estabilidade.

Ordem de trabalho prevista:

1. Configurar a Swaybar padrão para exibir o percentual da bateria.
2. Instalar e configurar o Git.
3. Configurar a identidade Git e autenticação SSH com o GitHub.
4. Clonar o repositório Holocron existente.
5. Começar a versionar os arquivos de configuração e a documentação.
6. Prosseguir com a configuração do ambiente de terminal, avaliando Zsh e Starship.
7. Validar outros recursos do notebook, como áudio, Bluetooth, suspensão, HDMI e conector P2.

A instalação de ferramentas adicionais e a personalização visual serão avaliadas conforme surgirem necessidades concretas.

---

**Situação geral:** Debian instalado e funcional, com Wi-Fi, Sway, terminal, navegador, teclado e controle de brilho operacionais. A configuração está em andamento, com foco imediato em completar as funcionalidades básicas da interface e preparar o versionamento do projeto Holocron.
