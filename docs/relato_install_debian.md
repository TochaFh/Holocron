# Instalação do Debian — Holocron

**Projeto:** Holocron  
**Equipamento:** Lenovo IdeaPad Slim 3 15AHP10  
**MTM:** `83TY000JBO`  
**Distribuição:** Debian GNU/Linux 13 (Trixie)  
**Arquitetura:** amd64  
**Data da instalação:** novembro de 2026

---

## 1. Objetivo

Registrar o processo de instalação limpa do Debian no notebook do projeto Holocron, incluindo as decisões tomadas durante a instalação, o particionamento realizado e as primeiras verificações de hardware e sistema.

A instalação foi conduzida com uma abordagem minimalista: em vez de instalar um ambiente gráfico completo, optamos por começar com o sistema básico e construir gradualmente o ambiente de trabalho.

O objetivo é compreender cada componente instalado, evitar dependências desnecessárias e manter o processo documentado e reproduzível.

## 2. Preparação

### 2.1 Hardware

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

O backup dos arquivos pessoais, projetos, documentos acadêmicos, arquivos do Reaper e relatórios de diagnóstico foi realizado antes da instalação.

### 2.2 Mídia de instalação

- ISO: `debian-13.6.0-amd64-netinst`
- Pendrive: SanDisk de aproximadamente 62 GB.
- Gerenciador de boot: Ventoy.
- Inicialização: `Boot in normal mode`.

O Secure Boot precisou ser desativado na BIOS para permitir a inicialização do Ventoy, que inicialmente apresentou uma mensagem de segurança.

A BIOS já havia sido atualizada para a versão `QACN32WW`.

## 3. Decisões de instalação

| Item | Configuração escolhida |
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

### 3.1 Conta administrativa

A senha de root foi deixada em branco durante a instalação, fazendo com que a conta root permaneça bloqueada para login direto.

O usuário `choyos` foi criado e será utilizado para as atividades cotidianas, recorrendo ao `sudo` para operações administrativas.

### 3.2 Criptografia

Foi decidido não utilizar LUKS.

A escolha prioriza uma inicialização mais simples, sem a necessidade de informar uma senha adicional antes de iniciar o sistema.

Essa decisão implica que a proteção dos dados depende de outras medidas, como senha da conta, bloqueio de tela e backups. A criptografia de disco não está presente nesta instalação.

### 3.3 Particionamento

Foi escolhida a opção de particionamento guiado, utilizando todo o SSD Micron NVMe.

O instalador criou automaticamente as partições necessárias para a inicialização UEFI, o sistema de arquivos raiz e a swap.

Não foi criada uma partição `/home` independente.

## 4. Seleção de software

Na etapa de seleção de software (*Software selection*), foram desmarcados os ambientes gráficos e os demais serviços opcionais.

Apenas a opção abaixo permaneceu selecionada:

- `standard system utilities`

Consequentemente, a instalação inicial não inclui GNOME, KDE, Xfce, Sway ou outro ambiente gráfico.

Também não foram selecionados:

- Debian desktop environment;
- Web server;
- SSH server;
- Debian Blend.

A configuração do ambiente gráfico e das ferramentas de trabalho será realizada posteriormente, de maneira incremental.

## 5. Configuração dos repositórios

Durante a instalação, foi selecionado um mirror brasileiro, com utilização dos repositórios oficiais do Debian.

O proxy HTTP foi deixado em branco.

Na primeira inspeção, o arquivo `/etc/apt/sources.list` apresentava entradas para:

- `trixie`;
- `trixie-security`;
- `trixie-updates`.

Os componentes habilitados incluem `main` e `non-free-firmware`.

As entradas `deb-src` também estão presentes, permitindo consultar os códigos-fonte dos pacotes.

O arquivo `/etc/apt/sources.list.d/debian.sources` não existe nesta instalação; foi utilizado o formato tradicional `sources.list`.

## 6. Primeira inicialização

Após a conclusão do instalador, o pendrive foi removido antes de prosseguir com a reinicialização.

O sistema iniciou corretamente e apresentou o prompt de login em modo texto:

```text
holocron login:
```

O login com o usuário `choyos` foi realizado com sucesso.

### 6.1 Versão do sistema

Comando:

```bash
cat /etc/os-release
```

Resultado relevante:

```text
PRETTY_NAME="Debian GNU/Linux 13 (trixie)"
VERSION_ID="13"
VERSION_CODENAME=trixie
DEBIAN_VERSION_FULL=13.8
```

Embora a mídia utilizada fosse a ISO Debian 13.6.0, o sistema instalado reportou a versão 13.8 após a instalação e atualização dos pacotes durante o processo.

### 6.2 Processador

O comando `lscpu` confirmou:

- Arquitetura: `x86_64`;
- Processador: AMD Ryzen 7 8840HS;
- 8 núcleos físicos;
- 16 CPUs lógicas;
- Virtualização AMD-V disponível.

### 6.3 Memória RAM e swap

Comando:

```bash
free -h
```

Resultado observado:

```text
               total        used        free
Mem:             13Gi       570Mi        12Gi
Swap:            13Gi          0B        13Gi
```

O sistema reconheceu a memória disponível e a swap foi criada e ativada corretamente.

A diferença entre os 16 GB físicos e os aproximadamente 13 GiB reportados é esperada, considerando unidades de medida e memória reservada pelo hardware.

### 6.4 Particionamento efetivo

Comando:

```bash
lsblk -o NAME,SIZE,FSTYPE,TYPE,MOUNTPOINTS
```

Resultado:

```text
NAME        SIZE FSTYPE TYPE MOUNTPOINTS
nvme0n1   476.9G        disk
├─nvme0n1p1 976M vfat   part /boot/efi
├─nvme0n1p2 462.2G ext4   part /
└─nvme0n1p3 13.8G swap   part [SWAP]
```

O resultado confirma:

- Partição EFI de aproximadamente 976 MB;
- Partição raiz ext4 de aproximadamente 462,2 GB;
- Partição swap de aproximadamente 13,8 GB;
- Ausência de LUKS e LVM.

O particionamento corresponde ao planejado.

## 7. Reconhecimento do hardware

Foi utilizado:

```bash
lspci -nnk
```

Os dispositivos relevantes foram identificados:

| Dispositivo | Driver em uso | Situação |
|---|---|---|
| Realtek RTL8852BE | `rtw89_8852be` | Driver carregado |
| AMD Radeon 780M | `amdgpu` | Driver carregado |
| Micron NVMe | `nvme` | Reconhecido |
| Realtek RTS522A Card Reader | `rtsx_pci` | Driver carregado |
| AMD USB Controllers | `xhci_hcd` | Drivers carregados |
| AMD Audio Controllers | `snd_hda_intel` / `snd_pci_ps` | Drivers carregados |
| AMD CCP/PSP | `ccp` | Reconhecido |

### 7.1 Placa gráfica

O comando:

```bash
lspci -nnk | grep -A3 -E 'VGA|3D|Display'
```

retornou:

```text
04:00.0 VGA compatible controller:
Advanced Micro Devices, Inc. [AMD/ATI] Phoenix3
Kernel driver in use: amdgpu
Kernel modules: amdgpu
```

A Radeon 780M foi reconhecida e está utilizando o driver `amdgpu`.

A aceleração gráfica 3D ainda precisa ser verificada.

### 7.2 Wi-Fi

A placa Realtek RTL8852BE foi identificada e o driver `rtw89_8852be` está carregado.

A interface encontrada foi:

```text
wlp1s0
```

Entretanto, na primeira inspeção, ela estava no estado `DOWN`, sem endereço IP.

As ferramentas `iw` e `rfkill` não estavam instaladas:

```text
-bash: iw: command not found
-bash: rfkill: command not found
```

A ausência dessas ferramentas não indica ausência do driver. O funcionamento efetivo da conexão Wi-Fi ainda não foi validado no Debian.

### 7.3 Gerenciamento de rede

A inspeção dos pacotes instalados identificou:

| Pacote | Situação |
|---|---|
| `ifupdown` | Instalado |
| `wpasupplicant` | Instalado |
| `network-manager` | Não instalado |
| `iwd` | Não instalado |

A instalação e configuração de um gerenciador de rede ainda estão pendentes.

O NetworkManager foi considerado como uma opção para o gerenciamento de rede, especialmente pela integração com ambientes gráficos e disponibilidade da ferramenta `nmcli`, mas ainda não foi instalado.

## 8. Estado atual da instalação

A instalação básica foi concluída e o sistema inicia corretamente em modo texto.

| Item | Situação |
|---|---|
| Debian 13 | Instalado |
| Boot UEFI | Funcionando |
| Login de usuário | Funcionando |
| Particionamento | Conforme planejado |
| Memória RAM | Reconhecida |
| Swap | Ativa |
| SSD NVMe | Reconhecido |
| Radeon 780M | Driver carregado |
| Wi-Fi RTL8852BE | Driver carregado; conexão pendente |
| Áudio | Controladores reconhecidos; funcionamento pendente |
| Bluetooth | Funcionamento no Debian ainda não testado |
| Ambiente gráfico | Não instalado |
| NetworkManager | Não instalado |

## 9. Próximas etapas

As próximas atividades devem ser realizadas gradualmente, validando cada camada antes de avançar.

### 9.1 Rede e firmware

- Instalar ferramentas de diagnóstico de rede;
- Verificar eventuais bloqueios de rádio;
- Configurar o gerenciamento de rede;
- Testar a conexão Wi-Fi;
- Investigar firmware adicional caso necessário.

### 9.2 Sistema básico

- Revisar e atualizar os pacotes;
- Verificar firmware e versão do kernel;
- Inspecionar serviços ativos;
- Verificar bateria, suspensão e retomada;
- Testar HDMI e conector P2.

### 9.3 Gráficos e ambiente de trabalho

- Verificar aceleração gráfica;
- Avaliar a infraestrutura Wayland;
- Comparar as alternativas de ambiente gráfico;
- Implementar o ambiente escolhido somente após validar a compatibilidade.

### 9.4 Áudio

- Verificar ALSA e dispositivos disponíveis;
- Avaliar PipeWire e WirePlumber;
- Testar saída e entrada de áudio;
- Preparar o sistema para utilização com Reaper.

### 9.5 Documentação

Registrar as decisões, os pacotes instalados, os comandos relevantes e os resultados dos testes no repositório Holocron.

---

## 10. Observações

- A instalação foi realizada a partir da ISO Debian 13.6.0, mas o sistema reportou Debian 13.8 na primeira inspeção.
- O Secure Boot foi desativado para permitir a inicialização do Ventoy. Seu estado futuro ainda deve ser avaliado.
- A instalação não utiliza criptografia de disco.
- Nenhum ambiente gráfico foi instalado deliberadamente.
- A presença de um driver carregado não substitui o teste funcional do dispositivo.
- As ferramentas e configurações futuras devem ser escolhidas conforme as necessidades reais do sistema.

**Situação:** instalação básica concluída; etapa de reconhecimento e validação inicial do hardware em andamento.
