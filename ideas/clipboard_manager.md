# Holocron Clipboard Manager (HCM)

## Visão geral

Desenvolver um gerenciador de clipboard próprio para Wayland, inicialmente voltado ao Sway, combinando persistência do conteúdo atual com histórico de cópias.

## Objetivos

- Manter o conteúdo copiado disponível mesmo após o fechamento da aplicação de origem.
- Armazenar e organizar um histórico de itens copiados.
- Suportar diferentes formatos, incluindo texto e imagens.
- Oferecer uma interface gráfica própria para pesquisar, visualizar e recuperar itens.
- Integrar o acesso ao histórico com o Waybar e atalhos de teclado.

## Direção técnica

Estudar o desenvolvimento de um daemon em **Rust**, aproveitando bibliotecas e protocolos existentes do Wayland.

O projeto será desenvolvido gradualmente, começando pelo funcionamento do clipboard e do histórico, antes de avançar para a interface gráfica.

**Status:** Ideia pendente para desenvolvimento futuro.

