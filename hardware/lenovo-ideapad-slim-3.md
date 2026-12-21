# Lenovo IdeaPad Slim 3 15AHP10

## 1. Identificação do equipamento

**Projeto:** Holocron  
**Modelo:** Lenovo IdeaPad Slim 3 15AHP10  
**MTM:** `83TY000JBO`  
**Data do registro:** 18/12/2026

### 1.1 Especificações de hardware

| Componente | Identificação |
|---|---|
| Processador | AMD Ryzen 7 8840HS |
| GPU integrada | AMD Radeon 780M |
| Memória | 16 GB Samsung DDR5, 5600 MT/s |
| Armazenamento | SSD NVMe Micron MTFDKCD512QGN, 512 GB nominais |
| Wi-Fi | Realtek RTL8852BE, Wi-Fi 6 |
| Tela | 15,3", 1920 × 1200, 60 Hz |
| Bateria | BYD L24B3PK3, capacidade nominal de 50 Wh |

O SSD aparece no Windows com aproximadamente 476,94 GB de capacidade reportada, valor esperado para uma unidade comercializada como 512 GB.

## 2. Firmware e atualizações

O BIOS foi atualizado da versão `QACN28WW` para `QACN32WW`.

Após a atualização, o Lenovo Vantage não indicava outras atualizações pendentes. A etapa de atualização de firmware e drivers pelo utilitário da Lenovo foi concluída conforme as atualizações disponibilizadas naquele momento.

## 3. Validação de hardware no Windows

Os testes abaixo foram realizados antes da instalação do Debian.

### 3.1 Diagnósticos Lenovo

Foram executadas as ferramentas de diagnóstico da Lenovo:

- **Lenovo Hardware Scan:** 9 de 9 módulos aprovados, sem falhas reportadas.
- **Lenovo Diagnostics — teste rápido:** 10 de 10 testes concluídos com aprovação.
- Um subteste de Bluetooth foi cancelado porque não havia um dispositivo conectado durante sua execução. Isso não foi reportado como falha.
- Houve avisos em alguns subtestes de Wi-Fi, mas o adaptador foi reconhecido e a conexão foi testada manualmente com sucesso.

Os relatórios dos testes foram salvos no repositório em `logs/lenovo-windows/`.

### 3.2 SSD e memória

- O teste SMART, de temperatura, confiabilidade e leitura do SSD foi aprovado.
- A temperatura observada no teste do SSD foi de aproximadamente 40 °C.
- O teste de memória RAM foi aprovado.

### 3.3 Testes manuais de conectividade e periféricos

| Recurso | Resultado |
|---|---|
| Wi-Fi | Testado; funcionamento aparentemente normal |
| Bluetooth | Testado com controle Xbox e caixa de som; ambos funcionaram |
| USB | Uma porta testada com mouse e carregamento de caixa de som; funcionamento normal |
| Teclado | Testado; funcionamento normal |
| Câmera | Testada; funcionamento normal |
| Microfone | Testado; funcionamento normal |
| HDMI | Não testado |
| Conector P2 (áudio) | Não testado |

HDMI e P2 não foram testados durante essa etapa.

## 4. Bateria

Foi gerado um relatório de bateria do Windows com os seguintes dados:

| Indicador | Valor |
|---|---:|
| Capacidade de projeto | 50.000 mWh |
| Capacidade de carga completa reportada | 53.170 mWh |
| Ciclos registrados | 2 |
| Fabricante | BYD |
| Modelo | L24B3PK3 |

A capacidade de carga completa reportada corresponde a aproximadamente 106,3% da capacidade de projeto. Em uma bateria nova, essa diferença pode ocorrer por estimativa, calibração e variação de fabricação; isoladamente, não indica defeito.

### 4.1 Modo de conservação

Foi discutido o funcionamento do modo de conservação da bateria da Lenovo, que limita a carga máxima. O limite exato depende do modelo e do firmware.

A orientação considerada foi utilizar esse modo quando o notebook permanecer frequentemente conectado à tomada e desativá-lo quando for necessário priorizar a autonomia.

A disponibilidade de controle no Debian depende do suporte exposto pelo kernel e pelo firmware.

## 5. Licença do Windows

Foi discutido que, em notebooks vendidos com Windows pré-instalado, a licença OEM normalmente está vinculada ao equipamento e a ativação costuma ser recuperada automaticamente ao reinstalar a mesma edição do Windows no mesmo dispositivo.

A remoção do Windows do SSD não costuma apagar a chave OEM armazenada no firmware UEFI nem a licença digital associada ao hardware.

**Não armazenar uma chave de produto em um repositório Git público.**