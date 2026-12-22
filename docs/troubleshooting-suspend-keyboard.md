# Teclado interno deixa de funcionar após suspensão

**Projeto:** Holocron\
**Equipamento:** Lenovo IdeaPad Slim 3 15AHP10\
**MTM:** `83TY000JBO`\
**Identificação reportada pelo kernel:** produto `83TY`, família
`Ideapad Slim 3 15AHP10`, placa `LNVNB161216`\
**Sistema:** Debian GNU/Linux 13 (Trixie)\
**Kernel testado:** `6.12.122+deb13-amd64`\
**BIOS:** `QACN32WW`\
**Data do diagnóstico e correção:** 22/12/2026\
**Status:** corrigido com `amd_pmc.delay_suspend=1`; validado após
reinicialização.

## 1. Sintoma

Ao executar uma suspensão manual com `systemctl suspend`, o notebook
retomava a sessão, mas o teclado interno deixava de responder. Em alguns
testes, o touchpad continuava funcionando; em outro, também parou de
responder depois de alguns instantes. Foi necessário forçar o
desligamento pelo botão de energia em uma das ocorrências.

O problema foi reproduzido sem `swayidle` e sem `swaylock`. Portanto,
não havia evidência de que o bloqueador de tela ou o gerenciamento de
inatividade do Sway fossem a causa.

O sistema utiliza `s2idle` como estado de suspensão disponível:

``` text
/sys/power/mem_sleep: [s2idle]
```

## 2. Diagnóstico

O teclado interno é exposto pelo caminho PS/2/i8042:

``` text
AT Translated Set 2 keyboard
/devices/platform/i8042/serio0/input/input0
```

O touchpad é um dispositivo I2C HID separado:

``` text
ELAN06FA:00 04F3:327E
```

Em ciclos de suspensão anteriores à correção, os logs mostraram, entre
outras mensagens:

``` text
atkbd serio0: Failed to deactivate keyboard on isa0060/serio0
ucsi_acpi USBC000:00: failed to re-enable notifications (-110)
```

O aviso `atkbd` apareceu tanto em um teste que falhou quanto em um teste
no qual o teclado voltou a funcionar. Por isso, ele não foi considerado,
isoladamente, uma explicação suficiente. O aviso `ucsi_acpi` também não
foi relacionado causalmente ao problema.

A investigação apontou para uma possível interação entre o controlador
embarcado (EC, *Embedded Controller*) do notebook e o processo de
entrada em suspensão `s2idle`. Há uma correção no driver AMD PMC que
atrasa a suspensão em 2,5 segundos para permitir que o EC conclua
tarefas antes de o sistema suspender.

O parâmetro `delay_suspend` está disponível no módulo `amd_pmc` do
kernel utilizado. Antes do teste, seu valor era `-1` (modo automático).

## 3. Solução aplicada

### 3.1 Teste temporário

Primeiro, a correção foi ativada apenas na sessão em execução:

``` bash
echo 1 | sudo tee /sys/module/amd_pmc/parameters/delay_suspend
```

A confirmação do valor foi feita com:

``` bash
cat /sys/module/amd_pmc/parameters/delay_suspend
```

Resultado:

``` text
1
```

Esse ajuste via `/sys` é temporário: altera o parâmetro do módulo
carregado no kernel atual, mas não cria uma configuração persistente.

### 3.2 Configuração permanente

Para reaplicar o parâmetro durante o carregamento do módulo em cada
inicialização, foi criado `/etc/modprobe.d/amd_pmc.conf` com o conteúdo:

``` text
options amd_pmc delay_suspend=1
```

Comando usado para editar:

``` bash
sudo nano /etc/modprobe.d/amd_pmc.conf
```

Depois, o notebook foi reiniciado:

``` bash
sudo reboot
```

### 3.3 Verificação após reinicialização

Após o reboot, o valor foi consultado novamente:

``` bash
cat /sys/module/amd_pmc/parameters/delay_suspend
```

O resultado foi `1`, confirmando que a configuração persistente foi
aplicada.

## 4. Validação

Com o parâmetro configurado, foi executada a suspensão manual:

``` bash
systemctl suspend
```

O notebook retomou a sessão e o teclado interno voltou a funcionar. O
teste foi repetido após a configuração permanente e também funcionou.

O log do kernel registrou explicitamente a aplicação do atraso:

``` text
amd_pmc AMDI0009:00: Delaying suspend by 2.5s because delay_suspend=1.
If this solves problems on your machine, please report this whole line to:
platform-driver-x86@vger.kernel.org so it can be automatically detected
as affected in the future.
System Vendor: "LENOVO"
Product Name: "83TY"
Product Family: "Ideapad Slim 3 15AHP10"
Board Vendor: "LENOVO"
Board Name: "LNVNB161216"
```

A mensagem é especialmente relevante porque identifica o produto e a
família exatos do notebook e confirma que o driver aplicou o atraso
solicitado.

Para consultar mensagens semelhantes após uma retomada:

``` bash
sudo journalctl -b -k --no-pager | grep -iE 'amd_pmc|delay|suspend'
```

**Resultado:** suspensão e retomada manual funcionando, incluindo o
teclado interno, com `delay_suspend=1`.

## 5. Alternativas investigadas, mas não aplicadas

### Parâmetros `i8042` (relato de outro usuário do mesmo modelo)

Foi encontrado um relato de um usuário de IdeaPad Slim 3 15AHP10 no qual
a seguinte linha de parâmetros de kernel teria resolvido um problema
semelhante:

``` text
i8042.debug=1 i8042.nopnp i8042.noloop
```

Esses parâmetros atuam no controlador de teclado PS/2. Não foram
aplicados neste equipamento porque o teste com `amd_pmc.delay_suspend=1`
resolveu o sintoma sem alterar a linha de inicialização do kernel.

### `amd_pmc.enable_stb=1`

Também foram encontrados relatos de usuários de IdeaPad com sintomas
semelhantes que utilizaram:

``` text
options amd_pmc enable_stb=1
```

Essa opção não foi aplicada. Há relatos de que forçar STB pode
prejudicar a entrada em estados de suspensão de menor consumo e aumentar
o gasto de bateria durante a suspensão. Como a autonomia é importante
neste notebook, preferiu-se testar primeiro `delay_suspend`.

## 6. Reversão

Para desfazer a configuração permanente:

``` bash
sudo rm /etc/modprobe.d/amd_pmc.conf
sudo reboot
```

Após reiniciar, o módulo voltará a utilizar o valor padrão/automático, a
menos que outro arquivo de configuração defina o mesmo parâmetro.

## 7. Referências técnicas

-   [Daniel Gibson ---
    amd_pmc-ideapad](https://github.com/DanielGibson/amd_pmc-ideapad):
    investigação, implementação e instruções do parâmetro
    `delay_suspend`.
-   [Patch upstream --- Delay suspend for some Lenovo
    Laptops](https://kernel.googlesource.com/pub/scm/linux/kernel/git/bluetooth/bluetooth-next/%2B/9b9e60dd31da054a37d601e9fcabdfd8a2bff354%5E!/):
    correção que introduz o atraso antes da suspensão para determinados
    notebooks Lenovo.
-   [Blog técnico de Daniel Gibson --- Running Linux on an AMD
    Zen3-based Lenovo IdeaPad Slim
    3](https://blog.gibson.sh/2026/06/03/ideapad-linux/): contexto
    técnico sobre o EC e a suspensão.

## 8. Observações

-   A correção foi validada neste equipamento, com o kernel
    `6.12.122+deb13-amd64` e BIOS `QACN32WW`.
-   O diagnóstico aponta para a interação entre o EC e a suspensão, mas
    não demonstra que todos os avisos `atkbd` ou `ucsi_acpi` observados
    anteriormente sejam causados pelo mesmo problema.
-   A configuração não depende de Sway, `swayidle` ou `swaylock`; o
    problema também foi reproduzido fora dessa combinação.
-   O teste documentado cobre a suspensão manual com
    `systemctl suspend`. Fechamento da tampa, botão de energia,
    suspensão automática e comportamento em diferentes condições de
    bateria ainda devem ser validados separadamente.
-   A própria mensagem do kernel solicita que o caso seja reportado aos
    mantenedores para que o modelo possa ser reconhecido automaticamente
    em futuras versões. Isso ainda não foi feito.
