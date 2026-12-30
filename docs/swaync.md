# SwayNotificationCenter

**Projeto:** Holocron  
**Sistema:** Debian 13 (Trixie)  
**Ambiente gráfico:** Sway / Wayland  
**Versão:** SwayNotificationCenter 0.11.0

## 1. Objetivo

O SwayNotificationCenter (SwayNC) é o sistema de notificações utilizado no Holocron. Ele substitui a necessidade de manter um daemon separado para notificações e oferece tanto notificações pop-up quanto uma central com histórico.

A configuração inicial prioriza funcionalidades essenciais, integração com o Sway e consistência visual com a Waybar, sem adicionar recursos que não são necessários neste momento.

## 2. Instalação

O pacote `sway-notification-center` foi instalado pelo Nala.

- **Pacote:** `sway-notification-center`
- **Versão instalada:** `0.11.0-1`
- **Executável:** `swaync`
- **Cliente de controle:** `swaync-client`

O pacote `libnotify-bin` também foi instalado para disponibilizar o comando `notify-send`, utilizado para gerar notificações de teste.

Para consultar a versão instalada:

```bash
swaync --version
```

## 3. Integração com o Sway

O daemon é iniciado automaticamente pela configuração do Sway.

Trecho adicionado a `~/.config/sway/config`:

```bash
exec swaync
bindsym $mod+n exec swaync-client -t -sw
```

- `exec swaync`: inicia o daemon durante a inicialização da sessão Sway.
- `bindsym $mod+n`: associa o atalho `Mod + N` à central de notificações.
- `-t`: alterna entre abrir e fechar a central.
- `-sw`: evita aguardar a conclusão do comando.

O atalho utiliza `$mod`, variável definida na configuração do Sway.

Para recarregar a configuração do Sway:

```text
Mod + Shift + C
```

## 4. Estrutura dos arquivos

As configurações pessoais são mantidas no repositório Holocron e disponibilizadas ao sistema por meio de links simbólicos.

```text
Holocron/
├── docs/
│   └── swaync.md
└── dotfiles/
    └── swaync/
        ├── config.json
        └── style.css
```

Links utilizados no sistema:

```text
~/.config/swaync/config.json
    -> ~/Holocron/dotfiles/swaync/config.json

~/.config/swaync/style.css
    -> ~/Holocron/dotfiles/swaync/style.css
```

Dessa forma, os arquivos efetivamente utilizados pelo SwayNC permanecem versionados no repositório.

## 5. Configuração funcional

O arquivo `config.json` utiliza o schema disponibilizado pelo próprio pacote:

```text
/etc/xdg/swaync/configSchema.json
```

As principais configurações adotadas são:

| Propriedade | Valor | Finalidade |
|---|---|---|
| `positionX` | `right` | Posicionamento horizontal |
| `positionY` | `top` | Posicionamento vertical |
| `layer` | `overlay` | Camada das notificações |
| `control-center-layer` | `top` | Camada da central |
| `layer-shell` | `true` | Integração com Layer Shell |
| `layer-shell-cover-screen` | `true` | Cobertura da tela pela central |
| `cssPriority` | `user` | Prioridade do CSS personalizado |
| `timeout` | `10` | Duração padrão das notificações, em segundos |
| `timeout-low` | `5` | Duração de notificações de baixa prioridade |
| `timeout-critical` | `0` | Notificações críticas sem fechamento automático |
| `fit-to-screen` | `true` | Ajuste à área disponível da tela |
| `relative-timestamps` | `true` | Exibição de horários relativos |
| `control-center-width` | `500` | Largura da central, em pixels |
| `control-center-height` | `600` | Altura da central, em pixels |
| `notification-window-width` | `500` | Largura das notificações, em pixels |
| `keyboard-shortcuts` | `true` | Atalhos internos do SwayNC |

### Widgets habilitados

A central utiliza somente os seguintes widgets:

1. `inhibitors` — exibe aplicações que estão inibindo determinados comportamentos.
2. `title` — título da central e botão para limpar notificações.
3. `dnd` — controle de Não Perturbe (Do Not Disturb).
4. `notifications` — lista de notificações recebidas.

Os textos dos widgets foram personalizados para manter a interface em inglês.

### Comportamento das notificações

- Clique esquerdo: executa a ação padrão, quando disponível; caso contrário, fecha a notificação.
- Clique direito: fecha a notificação.
- O histórico permanece disponível na central, mesmo após o desaparecimento de um pop-up por timeout.

## 6. Personalização visual

O arquivo `style.css` foi baseado no CSS fornecido pelo pacote e adaptado para a identidade visual do Holocron.

A referência estética é a configuração da Waybar, utilizando uma paleta baseada em Catppuccin Mocha.

### Identidade visual

| Propriedade | Valor |
|---|---|
| Fonte | Monocraft |
| Tamanho base | `15px` |
| Fundo da central | `rgba(30, 30, 46, 0.70)` |
| Fundo das notificações | `rgba(30, 30, 46, 0.96)` |
| Borda | `#313244` |
| Texto principal | `#f2f2f2` |
| Raio das bordas | `5px` |

### Organização das cores

Todas as cores utilizadas no CSS foram centralizadas no início do arquivo por meio de declarações `@define-color`.

Os nomes das variáveis seguem uma nomenclatura semântica, identificando a função da cor em vez de depender exclusivamente de seu valor hexadecimal.

Exemplos:

- `color-control-center-bg`
- `color-notification-bg`
- `color-border`
- `color-text-primary`
- `color-surface-hover`
- `color-dnd-switch-active-bg`
- `color-shadow-soft`

Essa organização facilita futuras alterações de paleta e prepara o CSS para uma possível integração com o sistema centralizado de temas do Holocron.

### Elementos personalizados

Foram ajustados:

- Fundo, bordas e cantos da central.
- Aparência dos pop-ups e dos grupos de notificações.
- Tipografia de título, corpo e horário das notificações.
- Tamanho e espaçamento do título da central.
- Aparência do controle de Não Perturbe.
- Botões de fechamento e demais elementos da interface.

O CSS foi refatorado para manter as regras relacionadas aos recursos efetivamente utilizados, evitando carregar personalizações de widgets que não fazem parte do escopo atual.

## 7. Comandos úteis

O `swaync-client` permite controlar o daemon pelo terminal.

| Comando | Função |
|---|---|
| `swaync-client --toggle-panel` | Alterna a central |
| `swaync-client --open-panel` | Abre a central |
| `swaync-client --close-panel` | Fecha a central |
| `swaync-client --toggle-dnd` | Alterna Não Perturbe |
| `swaync-client --get-dnd` | Consulta o estado de Não Perturbe |
| `swaync-client --dnd-on` | Ativa Não Perturbe |
| `swaync-client --dnd-off` | Desativa Não Perturbe |
| `swaync-client --count` | Consulta a quantidade de notificações |
| `swaync-client --close-all` | Fecha todas as notificações |
| `swaync-client --reload-css` | Recarrega o CSS |

Para gerar uma notificação manualmente:

```bash
notify-send "Holocron" "Notificação de teste"
```

Para recarregar o CSS após uma alteração:

```bash
swaync-client --reload-css
```

## 8. Validação

A implementação foi validada durante a configuração do ambiente:

- SwayNC inicia automaticamente junto com a sessão Sway.
- O atalho `Mod + N` abre e fecha a central.
- A central e os pop-ups utilizam a configuração visual personalizada.
- O controle de Não Perturbe está disponível.
- O CSS refatorado foi aplicado com sucesso.

Não foi realizada uma bateria formal de testes para todos os comportamentos de notificações, agrupamentos, histórico e Não Perturbe. A decisão foi validar o funcionamento geral e observar o comportamento durante o uso cotidiano, corrigindo eventuais problemas conforme surgirem.

## 9. Escopo e melhorias futuras

A configuração atual mantém o SwayNC focado em notificações e histórico.

Os seguintes recursos ficam fora do escopo desta implementação:

- Controles de mídia.
- Controles de volume e brilho.
- Integração com controles de Wi-Fi.
- Widgets adicionais na central.
- Avisos personalizados de bateria baixa.

Os avisos de bateria baixa serão tratados em um módulo separado, aproveitando o sistema de notificações já implementado.

A centralização das paletas de cores dos diferentes componentes do ambiente também permanece como uma melhoria futura do projeto.

---

**Situação:** implementação funcional e personalização visual concluídas. A configuração está pronta para uso cotidiano e versionamento no repositório Holocron.
