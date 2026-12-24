# Gerenciamento de pacotes e gerenciador de arquivos

**Projeto:** Holocron  
**Data:** 23/12/2026

## 1. Nala

Foi instalado o **Nala** como interface alternativa para o APT, utilizando os repositórios oficiais do Debian.

A partir desta etapa, o Nala será a ferramenta preferencial para operações cotidianas de gerenciamento de pacotes no projeto, sempre que possível.

Principais vantagens consideradas:
- Saída de terminal mais organizada.
- Possibilidade de downloads paralelos.
- Histórico de operações.
- Ferramenta para seleção de mirrors.

O APT permanece disponível e continua sendo a ferramenta fundamental de gerenciamento de pacotes do Debian, podendo ser utilizado quando necessário, especialmente em scripts, documentação e situações de compatibilidade.

## 2. Nemo

Foi instalado o **Nemo**, gerenciador de arquivos do ecossistema Cinnamon, para experimentação no ambiente Sway.

A escolha foi motivada por:
- Interface gráfica tradicional.
- Suporte a múltiplas abas.
- Personalização por temas GTK e pacotes de ícones.
- Conjunto de funcionalidades intermediário entre simplicidade e recursos avançados.
- Compatibilidade com a proposta de utilizar aplicações GTK no ambiente Sway.

O Nemo será avaliado antes de ser considerado o gerenciador de arquivos definitivo do Holocron.

## 3. Personalização visual

A personalização do Nemo foi adiada para uma etapa posterior.

A intenção é definir uma identidade visual consistente para o ambiente, contemplando aplicações GTK, cores, temas, ícones e demais componentes do sistema.

Nenhum tema visual foi definido nesta etapa.

## 4. Estado atual

- [x] Instalação do Nala.
- [x] Definição do Nala como interface preferencial para gerenciamento cotidiano de pacotes.
- [x] Instalação do Nemo para experimentação.
- [ ] Avaliação das funcionalidades e usabilidade do Nemo.
- [ ] Definição do gerenciador de arquivos definitivo.
- [ ] Personalização visual integrada ao restante do ambiente.
