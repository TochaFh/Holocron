# Diagnóstico e solução de problemas

Este documento reúne problemas encontrados durante a utilização do Holocron, seus diagnósticos e as soluções aplicadas.

## 1. Wi-Fi bloqueado por software após a instalação

**Data:** 18/12/2026  
**Sistema:** Debian GNU/Linux 13 (Trixie)  
**Hardware:** Lenovo IdeaPad Slim 3 15AHP10  
**Adaptador Wi-Fi:** Realtek RTL8852BE (Wi-Fi 6)  
**Driver:** `rtw89_8852be`  
**Interface:** `wlp1s0`

### 1.1 Sintoma

Após a instalação do Debian, o adaptador Wi-Fi interno não conseguia estabelecer conexão com a rede.

A interface `wlp1s0` encontrava-se inicialmente em estado `DOWN`, sem rota de rede disponível. As tentativas de acesso à Internet também apresentavam falhas de resolução DNS.

O adaptador era reconhecido pelo sistema, portanto o problema não indicava necessariamente ausência de driver ou incompatibilidade com o hardware.

### 1.2 Diagnóstico

Durante a investigação, verificamos o estado dos dispositivos de bloqueio por rádio utilizando os arquivos disponibilizados pelo subsistema `rfkill`:

```bash
cat /sys/class/rfkill/rfkill*/{name,soft,hard}
```

Foram identificados quatro dispositivos:

| Dispositivo | Bloqueio por software | Bloqueio por hardware |
|---|---:|---:|
| `hci0` | 1 | 0 |
| `ideapad_wlan` | 1 | 0 |
| `ideapad_bluetooth` | 1 | 0 |
| `phy0` | 1 | 0 |

O valor `1` em `soft` indica bloqueio por software, enquanto `0` em `hard` indica ausência de bloqueio físico.

O resultado apontou bloqueios por software nos dispositivos de rádio. Os dispositivos `ideapad_wlan` e `phy0` eram particularmente relevantes para o funcionamento do Wi-Fi.

### 1.3 Solução aplicada

Foi necessário remover o bloqueio por software dos dois dispositivos relacionados ao Wi-Fi.

Primeiro, executamos:

```bash
echo 0 | sudo tee /sys/class/rfkill/rfkill1/soft
```

Esse comando removeu o bloqueio do dispositivo `ideapad_wlan`.

Entretanto, a alteração não foi propagada automaticamente ao dispositivo físico de rádio (`phy0`). Por isso, também executamos:

```bash
echo 0 | sudo tee /sys/class/rfkill/rfkill3/soft
```

Após remover os dois bloqueios, a interface `wlp1s0` passou a ficar disponível (`UP`).

**Observação:** os índices `rfkill1` e `rfkill3` correspondem à identificação observada durante aquela sessão. Eles não devem ser considerados identificadores permanentes, pois a enumeração dos dispositivos pode variar entre inicializações. É necessário conferir os nomes antes de executar comandos direcionados a esses arquivos.

### 1.4 Reativação da interface

Com os bloqueios removidos, executamos:

```bash
sudo ifup wlp1s0
```

A operação foi concluída com sucesso.

O sistema já utilizava a infraestrutura de rede baseada em `ifupdown`, `wpa_supplicant` e `dhcpcd`. Não foi necessário instalar NetworkManager ou substituir a configuração de rede existente.

### 1.5 Validação

Após a correção:

- A interface Wi-Fi `wlp1s0` passou a ficar ativa.
- A conexão com a rede foi estabelecida.
- O acesso à Internet voltou a funcionar.
- `apt update` conseguiu consultar os repositórios normalmente.
- Após reiniciar o notebook, a interface permaneceu ativa e o Wi-Fi continuou funcionando.

A persistência após a reinicialização indicou que não foi necessário repetir manualmente o procedimento a cada inicialização.

### 1.6 Diagnóstico final

O problema foi causado por bloqueios de rádio por software registrados no subsistema `rfkill`.

A remoção do bloqueio dos dispositivos `ideapad_wlan` e `phy0`, seguida da reativação da interface `wlp1s0`, restabeleceu o funcionamento do adaptador Wi-Fi interno.

Não foi necessário substituir o driver, instalar outro gerenciador de rede ou modificar a arquitetura de conectividade do Debian.

### 1.7 Referência de diagnóstico

Os comandos abaixo foram utilizados durante a investigação e podem ser úteis em futuras ocorrências:

**Identificar os dispositivos `rfkill`:**

```bash
for device in /sys/class/rfkill/rfkill*; do
    echo "Dispositivo: $(cat "$device/name")"
    echo "Soft: $(cat "$device/soft")"
    echo "Hard: $(cat "$device/hard")"
    echo
done
```

**Verificar interfaces de rede:**

```bash
ip link show
```

**Consultar a configuração da interface:**

```bash
cat /etc/network/interfaces
```

**Observação de segurança:** arquivos de configuração de rede podem conter credenciais Wi-Fi. Antes de versioná-los no Git, é necessário remover ou externalizar senhas e outros dados sensíveis.