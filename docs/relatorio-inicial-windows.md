# Relatório inicial --- validação do notebook no Windows

**Projeto:** Holocron\
**Equipamento:** Lenovo IdeaPad Slim 3 15AHP10\
**Identificação do modelo (MTM):** `83TY000JBO`\
**Data do registro:** 18/12/2026\
**Objetivo:** registrar as verificações realizadas no Windows antes da
instalação do Debian.

## 1. Identificação do hardware

As informações levantadas durante a configuração inicial foram:

  Componente      Identificação
  --------------- ------------------------------------------------
  Processador     AMD Ryzen 7 8840HS
  GPU integrada   AMD Radeon 780M
  Memória         16 GB Samsung DDR5, 5600 MT/s
  Armazenamento   SSD NVMe Micron MTFDKCD512QGN, 512 GB nominais
  Wi-Fi           Realtek RTL8852BE, Wi-Fi 6
  Tela            15,3", 1920 × 1200, 60 Hz
  Bateria         BYD L24B3PK3, capacidade nominal de 50 Wh

O SSD aparece no Windows com aproximadamente 476,94 GB disponíveis em
capacidade nominal reportada, valor esperado para uma unidade
comercializada como 512 GB.

## 2. Firmware e atualizações

-   O BIOS foi atualizado da versão `QACN28WW` para `QACN32WW`.
-   Após a atualização, o Lenovo Vantage não indicava outras
    atualizações pendentes.
-   A etapa de atualização de firmware e drivers pelo utilitário da
    Lenovo foi, portanto, concluída conforme as atualizações
    disponibilizadas naquele momento.

## 3. Testes de hardware

### 3.1 Diagnóstico Lenovo

Foram executadas as ferramentas de diagnóstico da Lenovo:

-   **Lenovo Hardware Scan:** 9 de 9 módulos aprovados, sem falhas
    reportadas.
-   **Lenovo Diagnostics --- teste rápido:** 10 de 10 testes concluídos
    com aprovação.
-   Um subteste de Bluetooth foi cancelado porque não havia um
    dispositivo conectado durante sua execução. Isso não foi reportado
    como falha.
-   Houve avisos em alguns subtestes de Wi-Fi, mas o adaptador foi
    reconhecido e a conexão foi testada manualmente com sucesso.

Os relatórios dos testes foram salvos para consulta futura.

### 3.2 SSD e memória

-   O teste SMART, de temperatura, confiabilidade e leitura do SSD foi
    aprovado.
-   A temperatura observada no teste do SSD foi de aproximadamente 40
    °C.
-   O teste de memória RAM foi aprovado.

### 3.3 Testes manuais de conectividade e periféricos

  -----------------------------------------------------------------------
  Recurso                             Resultado
  ----------------------------------- -----------------------------------
  Wi-Fi                               Testado; funcionamento
                                      aparentemente normal

  Bluetooth                           Testado com controle Xbox e caixa
                                      de som; ambos funcionaram

  USB                                 Uma porta testada com mouse e
                                      carregamento de caixa de som;
                                      funcionamento normal

  Teclado                             Testado; funcionamento normal

  Câmera                              Testada; funcionamento normal

  Microfone                           Testado; funcionamento normal

  HDMI                                Não testado

  Conector P2 (áudio)                 Não testado
  -----------------------------------------------------------------------

HDMI e P2 ficaram pendentes por falta de necessidade ou de equipamentos
para o teste. Podem ser verificados posteriormente, inclusive já no
Debian.

## 4. Estado da bateria

Foi gerado um relatório de bateria do Windows com os seguintes dados:

  Indicador                                           Valor
  ---------------------------------------- ----------------
  Capacidade de projeto                          50.000 mWh
  Capacidade de carga completa reportada         53.170 mWh
  Ciclos registrados                                      2
  Fabricante / modelo                        BYD / L24B3PK3

A capacidade de carga completa reportada corresponde a aproximadamente
106,3% da capacidade de projeto. Em uma bateria nova, essa diferença
pode ocorrer por estimativa, calibração e variação de fabricação;
isoladamente, não indica defeito.

### 4.1 Modo de conservação

Foi discutido o uso do modo de conservação da bateria da Lenovo, que
limita a carga máxima (o limite exato depende do modelo e firmware).

Orientação de uso: - Quando o notebook ficar frequentemente conectado à
tomada, especialmente em períodos de uso intenso em casa, manter o modo
de conservação ativado. - Quando for necessário priorizar autonomia para
passar o dia fora, desativá-lo e carregar a bateria completamente antes
de sair.

A configuração costuma ser mantida pelo firmware/controlador embarcado,
mas sua persistência após a remoção do Windows deve ser confirmada no
próprio equipamento. No Debian, a disponibilidade de controle dependerá
do suporte exposto pelo kernel e pelo firmware.

## 5. Licença do Windows

Foi discutido que, em notebooks vendidos com Windows pré-instalado, a
licença OEM normalmente está vinculada ao equipamento e a ativação
costuma ser recuperada automaticamente ao reinstalar a mesma edição do
Windows no mesmo dispositivo.

A remoção do Windows do SSD não costuma apagar a chave OEM armazenada no
firmware UEFI nem a licença digital associada ao hardware. Ainda assim,
a edição licenciada (Home ou Pro) deve ser anotada caso seja necessário
reinstalar o Windows no futuro.

**Não armazenar uma chave de produto em um repositório Git público.**

## 6. Preparação para a instalação do Debian

As seguintes etapas foram confirmadas antes de avançar:

-   Arquivos pessoais importantes foram copiados para fora do SSD do
    notebook.
-   Projetos, documentos acadêmicos e arquivos do Reaper foram incluídos
    na conferência de backup.
-   Os relatórios de diagnóstico foram salvos fora do SSD.
-   A ativação do Windows foi conferida.
-   O pendrive Ventoy contém a imagem `debian-13.6.0-amd64-netinst`.
-   O notebook será conectado ao carregador durante a instalação.

A senha do LUKS ainda deve ser definida e guardada com segurança antes
de iniciar a instalação.

## 7. Plano de migração

A decisão é realizar uma instalação limpa do Debian, apagando o Windows
e as partições existentes no SSD. Não haverá dual boot.

Configurações já acordadas: - **Distribuição:** Debian 13 (Trixie),
imagem `amd64` netinst. - **Hostname:** `holocron`. - **Criptografia:**
utilizar LUKS para proteger o volume do sistema. - **Inicialização:**
manter uma partição EFI sem criptografia, necessária ao boot UEFI.

O particionamento detalhado ainda será definido no instalador. A
possibilidade de usar LVM dentro do LUKS será avaliada antes de
confirmar as alterações no disco.

### Observação sobre o Wi-Fi

O adaptador Realtek RTL8852BE foi identificado no Windows e funcionou
nos testes manuais. Durante a instalação ou no primeiro boot do Debian,
será necessário confirmar o funcionamento do driver e do firmware
correspondente. Se o Wi-Fi não estiver disponível imediatamente, isso
não significa que o adaptador esteja defeituoso; pode ser necessário
instalar ou ajustar o pacote de firmware apropriado.

## 8. Pendências e verificações posteriores

-   Definir e guardar a senha do LUKS.
-   Confirmar o funcionamento do Wi-Fi no Debian.
-   Verificar se o modo de conservação da bateria permanece ativo após a
    migração e se há interface de controle disponível no Linux.
-   Testar HDMI e P2 quando houver oportunidade.
-   Validar suspensão, retomada, autonomia e comportamento térmico no
    Debian.
-   Confirmar o funcionamento dos periféricos e demais componentes no
    novo sistema.

------------------------------------------------------------------------

**Situação:** validação inicial no Windows concluída; preparação para
instalação limpa do Debian em andamento.
