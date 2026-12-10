---
version: alpha
name: Faculdade Phorte
description: Design System da Faculdade Phorte (graduação e pós-graduação em Educação Física e Saúde). Vermelho e verde de marca, interface acessível (WCAG 2.2 AA), Poppins, pt-BR.
colors:
  primary: "#D42B2B"
  primary-dark: "#A81E1E"
  primary-subtle: "#FBEAEA"
  on-primary: "#FFFFFF"
  secondary: "#0B8434"
  secondary-dark: "#0D6B2E"
  secondary-subtle: "#EAF4EE"
  on-secondary: "#FFFFFF"
  brand-red: "#E64242"
  brand-green: "#13B241"
  footer-red: "#7D1B1B"
  background: "#FAFAFA"
  surface: "#FFFFFF"
  foreground: "#1A1A1A"
  muted: "#F4F6F9"
  muted-foreground: "#595959"
  ink-inverse: "#FAFAFA"
  ink-inverse-muted: "#C7C7C7"
  border: "#E5E5E5"
  border-interactive: "#8C8C8C"
  border-focus: "#6B6B6B"
  ring: "#7D1B1B"
  ring-inverse: "#FAFAFA"
  success: "#2E844A"
  success-subtle: "#EEF5F1"
  success-strong: "#276F3E"
  warning: "#DD7A01"
  warning-subtle: "#FCF4EB"
  warning-strong: "#945201"
  on-warning: "#1A1A1A"
  info: "#1D345E"
  info-subtle: "#EDF0F5"
  info-strong: "#142544"
  destructive: "#BA0517"
  destructive-subtle: "#F9EBEC"
typography:
  titulo-1:
    fontFamily: Poppins
    fontSize: 3rem
    fontWeight: 900
    lineHeight: 1.35
    letterSpacing: "-0.01em"
  titulo-1-celular:
    fontFamily: Poppins
    fontSize: 2.25rem
    fontWeight: 900
    lineHeight: 1.35
    letterSpacing: "-0.01em"
  titulo-2:
    fontFamily: Poppins
    fontSize: 2.25rem
    fontWeight: 700
    lineHeight: 1.35
    letterSpacing: "-0.01em"
  titulo-2-celular:
    fontFamily: Poppins
    fontSize: 1.875rem
    fontWeight: 700
    lineHeight: 1.35
    letterSpacing: "-0.01em"
  titulo-3:
    fontFamily: Poppins
    fontSize: 1.875rem
    fontWeight: 700
    lineHeight: 1.35
    letterSpacing: "-0.01em"
  titulo-3-celular:
    fontFamily: Poppins
    fontSize: 1.5rem
    fontWeight: 700
    lineHeight: 1.35
    letterSpacing: "-0.01em"
  titulo-4:
    fontFamily: Poppins
    fontSize: 1.25rem
    fontWeight: 700
    lineHeight: 1.35
    letterSpacing: "-0.01em"
  corpo:
    fontFamily: Poppins
    fontSize: 1rem
    fontWeight: 400
    lineHeight: 1.625
  apoio:
    fontFamily: Poppins
    fontSize: 0.875rem
    fontWeight: 500
    lineHeight: 1.375
  rotulo:
    fontFamily: Poppins
    fontSize: 0.75rem
    fontWeight: 700
    lineHeight: 1rem
    letterSpacing: 0.1em
  botao:
    fontFamily: Poppins
    fontSize: 0.875rem
    fontWeight: 500
    lineHeight: 1.25rem
  botao-lg:
    fontFamily: Poppins
    fontSize: 1rem
    fontWeight: 500
    lineHeight: 1.5rem
  numero-destaque:
    fontFamily: Poppins
    fontSize: 3rem
    fontWeight: 900
    lineHeight: 1.25
rounded:
  xs: 2px
  sm: 4px
  md: 6px
  lg: 8px
  xl: 12px
  2xl: 16px
  3xl: 24px
  full: 9999px
  controle: 8px
  campo: 6px
  superficie: 12px
  selo: 6px
spacing:
  espaco-0-5: 2px
  espaco-1: 4px
  espaco-2: 8px
  espaco-3: 12px
  espaco-4: 16px
  espaco-5: 20px
  espaco-6: 24px
  espaco-8: 32px
  espaco-10: 40px
  espaco-12: 48px
  espaco-16: 64px
  espaco-20: 80px
  espaco-24: 96px
  alvo-toque: 44px
  container-pagina: 1320px
  margem-pagina-celular: 16px
  margem-pagina: 24px
components:
  button-primary:
    backgroundColor: "{colors.primary}"
    textColor: "{colors.on-primary}"
    typography: "{typography.botao}"
    rounded: "{rounded.controle}"
    padding: 10px 16px
    height: 44px
  button-primary-hover:
    backgroundColor: "{colors.primary-dark}"
    textColor: "{colors.on-primary}"
  button-secondary:
    backgroundColor: "{colors.secondary}"
    textColor: "{colors.on-secondary}"
    typography: "{typography.botao}"
    rounded: "{rounded.controle}"
    padding: 10px 16px
    height: 44px
  button-secondary-hover:
    backgroundColor: "{colors.secondary-dark}"
    textColor: "{colors.on-secondary}"
  button-outline:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.foreground}"
    typography: "{typography.botao}"
    rounded: "{rounded.controle}"
    padding: 10px 16px
    height: 44px
  button-outline-hover:
    backgroundColor: "{colors.muted}"
    textColor: "{colors.foreground}"
  button-neutral:
    backgroundColor: "{colors.muted}"
    textColor: "{colors.foreground}"
    typography: "{typography.botao}"
    rounded: "{rounded.controle}"
    padding: 10px 16px
    height: 44px
  button-ghost:
    backgroundColor: transparent
    textColor: "{colors.muted-foreground}"
    typography: "{typography.botao}"
    rounded: "{rounded.controle}"
    padding: 10px 16px
    height: 44px
  button-tonal:
    backgroundColor: "{colors.secondary-subtle}"
    textColor: "{colors.secondary-dark}"
    typography: "{typography.botao}"
    rounded: "{rounded.controle}"
    padding: 10px 16px
    height: 44px
  button-destructive:
    backgroundColor: "{colors.destructive}"
    textColor: "{colors.on-primary}"
    typography: "{typography.botao}"
    rounded: "{rounded.controle}"
    padding: 10px 16px
    height: 44px
  button-lg:
    typography: "{typography.botao-lg}"
    padding: 12px 24px
    height: 48px
  button-sm:
    padding: 8px 12px
    height: 44px
  link:
    textColor: "{colors.primary}"
  link-hover:
    textColor: "{colors.primary-dark}"
  input:
    backgroundColor: "{colors.background}"
    textColor: "{colors.foreground}"
    typography: "{typography.apoio}"
    rounded: "{rounded.campo}"
    padding: 12px 16px
    height: 44px
  input-label:
    textColor: "{colors.muted-foreground}"
    typography: "{typography.rotulo}"
  input-help:
    textColor: "{colors.muted-foreground}"
  input-error:
    textColor: "{colors.destructive}"
  card:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.foreground}"
    rounded: "{rounded.superficie}"
    padding: 24px
  badge:
    backgroundColor: "{colors.primary}"
    textColor: "{colors.on-primary}"
    rounded: "{rounded.selo}"
    padding: 2px 10px
  badge-success:
    backgroundColor: "{colors.success}"
    textColor: "{colors.on-primary}"
  badge-warning:
    backgroundColor: "{colors.warning}"
    textColor: "{colors.on-warning}"
  badge-info:
    backgroundColor: "{colors.info}"
    textColor: "{colors.on-primary}"
  tag:
    backgroundColor: "{colors.primary}"
    textColor: "{colors.on-primary}"
    typography: "{typography.rotulo}"
    rounded: "{rounded.sm}"
    padding: 0 10px
    height: 20px
  tag-destaque:
    backgroundColor: "{colors.secondary}"
    textColor: "{colors.on-secondary}"
  alert-info:
    backgroundColor: "{colors.info-subtle}"
    textColor: "{colors.info-strong}"
    rounded: "{rounded.lg}"
    padding: 16px
  alert-success:
    backgroundColor: "{colors.success-subtle}"
    textColor: "{colors.success-strong}"
    rounded: "{rounded.lg}"
    padding: 16px
  alert-warning:
    backgroundColor: "{colors.warning-subtle}"
    textColor: "{colors.warning-strong}"
    rounded: "{rounded.lg}"
    padding: 16px
  alert-error:
    backgroundColor: "{colors.destructive-subtle}"
    textColor: "{colors.destructive}"
    rounded: "{rounded.lg}"
    padding: 16px
  tooltip:
    backgroundColor: "{colors.foreground}"
    textColor: "{colors.ink-inverse}"
    rounded: "{rounded.md}"
    padding: 8px 12px
  modal:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.foreground}"
    rounded: "{rounded.xl}"
    padding: 24px
    width: 448px
  accordion:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.foreground}"
    rounded: "{rounded.2xl}"
    padding: 24px
  navbar:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.foreground}"
    height: 84px
  navbar-faixa:
    backgroundColor: "{colors.footer-red}"
    textColor: "{colors.ink-inverse}"
    height: 40px
  hero:
    backgroundColor: "{colors.primary-dark}"
    textColor: "{colors.ink-inverse}"
    padding: 96px 24px
  footer:
    backgroundColor: "{colors.footer-red}"
    textColor: "{colors.ink-inverse}"
    padding: 48px 24px
---

## Overview

Faculdade Phorte: graduação e pós-graduação em Educação Física e Saúde. A interface é clara, direta e confiável — fundo quase branco, texto quase preto, o vermelho da marca nas ações e o verde na conversão (inscrição, matrícula, compra). Acessibilidade é requisito, não acabamento: WCAG 2.2 AA em tudo, alvo de toque de 44px, foco sempre visível, estado nunca só por cor. Todo texto em português do Brasil, inclusive `aria-label`, `alt` e `placeholder`.

Produtos que usam este sistema: site de Graduação, Cursos Livres, Pós-graduação e, depois, Edux, SIG/SIS e Área do Aluno.

## Colors

A regra central é **marca separada de interface**.

- **Marca, decorativa — `brand-red` (#E64242) e `brand-green` (#13B241):** só em áreas grandes e sem texto (fundo de mídia, ilustração, forma decorativa). Nunca atrás de texto pequeno nem como fundo de botão, selo ou controle: com branco dão 4,02:1 e 2,81:1, e reprovam no AA.
- **Primária — `primary` (#D42B2B, 5,02:1 com branco):** botão principal, link, número em destaque. Hover e superfície forte em `primary-dark` (#A81E1E, 7,32:1) — que é também o fundo do hero.
- **Secundária — `secondary` (#0B8434, 4,81:1):** reservada à conversão: "Quero me inscrever", "Inscreva-se", e ao interruptor ligado. Hover em `secondary-dark`.
- **Vermelho do rodapé — `footer-red` (#7D1B1B):** fundo do rodapé e da faixa superior da navbar. É também o anel de foco (`ring`, 9,84:1 sobre o fundo).
- **Neutros:** `background` (#FAFAFA) para a página e os campos, `surface` (#FFFFFF) para cartão e modal, `foreground` (#1A1A1A) para texto, `muted-foreground` (#595959) para texto secundário.
- **Bordas:** `border` (#E5E5E5) é só divisória decorativa; o limite de controle interativo (campo, checkbox, botão contorno) é `border-interactive` (#8C8C8C, 3,22:1).
- **Estado em três tons:** sólido (`success`, `warning`, `info`, `destructive`) para selo; `-subtle` para fundo de alerta e `-strong` para o texto sobre ele (≥5,5:1). `info` é azul-marinho, para informação neutra. Sobre `warning` o texto é escuro.
- **Sobre fundo escuro:** texto em `ink-inverse` e `ink-inverse-muted`; o anel de foco passa a ser `ring-inverse` (claro).

## Typography

Poppins, auto-hospedada, em cinco pesos: 400, 500, 600, 700 e 900. Sem itálico — a fonte carregada não tem, e o navegador inventaria um itálico falso. Ênfase com peso, não com inclinação.

- Títulos com entrelinha 1,35 e espaçamento −0,01em. `titulo-1` em 900 (black); os demais em 700.
- Os títulos 1 a 3 têm um degrau menor no celular (`-celular`) e crescem a partir de 768px.
- `corpo` 16px/1,625 para texto corrido; `apoio` 14px para legenda e metadado; `rotulo` 12px, caixa-alta, 700, espaçado — rótulo de campo, sobretítulo e tag. 12px é o piso: nenhum texto menor.
- A tag HTML segue a hierarquia do documento (um `h1` por página, sem pular nível); o tamanho visual é escolhido à parte.

## Layout

- Contêiner de página de 1320px, centrado, com margem lateral de 16px no celular e 24px a partir de 768px.
- Três faixas, e só três: Celular (base, até 767px), Tablet (a partir de 768px) e Computador (a partir de 1024px). Não use outros breakpoints.
- Grades: uma coluna no celular, duas no tablet, duas a quatro no computador; espaço de 24px entre colunas.
- Seções com 64px de respiro vertical (80px a partir de 768px).
- Espaçamento só pela escala `espaco-*` (2, 4, 8, 12, 16, 20, 24, 32, 40, 48, 64, 80, 96px).
- Alvo de toque mínimo de 44×44px em qualquer controle. A única exceção é o botão com aparência de link, dentro de texto.

## Elevation & Depth

Quatro degraus de sombra, todos neutros e suaves:

- **Repouso** — cartão, botão sólido: `0 1px 3px rgb(0 0 0 / .1), 0 1px 2px -1px rgb(0 0 0 / .1)`.
- **Hover** — cartão clicável sob o ponteiro: `0 4px 6px -1px rgb(0 0 0 / .1), 0 2px 4px -2px rgb(0 0 0 / .1)`.
- **Flutuante** — aviso (toast), menu, balão: `0 10px 15px -3px rgb(0 0 0 / .1), 0 4px 6px -4px rgb(0 0 0 / .1)`.
- **Sobreposição** — modal: `0 20px 25px -5px rgb(0 0 0 / .1), 0 8px 10px -6px rgb(0 0 0 / .1)`.

Atrás do modal, um véu preto a 60% com desfoque leve. Camadas: dropdown 20, overlay 40, modal e cabeçalho fixo 50, aviso 60, "Pular para o conteúdo" 100.

Movimento curto: 150ms (padrão), 300ms, 500ms; entrar desacelera, sair acelera. Com `prefers-reduced-motion`, nada se move.

## Shapes

Raio por papel, a partir de uma base de 8px:

- Botão: 8px (`controle`).
- Campo de formulário: 6px (`campo`).
- Cartão, modal: 12px (`superficie`).
- Badge: 6px (`selo`); tag: 4px.
- Acordeão: 16px. Avatar, interruptor e barra de progresso: totalmente redondos.

Bordas de 1px. Foco: contorno de 2px na cor `ring`, afastado 2px do elemento — contorno, e não sombra, para continuar visível no modo de alto contraste do Windows.

## Components

- **Botão:** um primário (vermelho) por área. Verde (`button-secondary`) só para conversão. Alternativas em `button-outline`; a menos importante em `button-ghost`; destrutiva em `button-destructive`, sempre com confirmação. Rótulo é verbo curto. Botão só com ícone exige `aria-label`. Carregando: ícone girando + texto "Carregando…" para leitor de tela.
- **Link:** sempre sublinhado em texto corrido; o texto diz o destino, nunca "clique aqui". Nova aba avisa "(abre em nova aba)".
- **Campo:** rótulo visível acima (12px, caixa-alta, cinza), ligado ao campo. Ajuda e erro abaixo. Erro = borda `destructive` + ícone + texto que diz como corrigir. Obrigatório com asterisco vermelho. Em formulário com erro ao enviar, um resumo de erros no topo, com links para cada campo.
- **Checkbox, rádio, interruptor:** o rótulo inteiro é clicável (alvo de 44px). Checkbox e rádio marcados em `primary`; interruptor ligado em `secondary`.
- **Badge:** status ou categoria, com ícone à esquerda quando é estado (aprovado, em análise, recusado).
- **Tag:** rótulo de 1 a 3 palavras, caixa-alta, sobre foto ou no topo do cartão ("Inscrições abertas", "Últimas vagas", "Ao vivo" com ponto pulsante).
- **Alerta:** quatro tons (informação, sucesso, atenção, erro), cada um com seu ícone. Fica na página. O **aviso** (toast) usa o mesmo desenho, flutua no canto inferior direito e some após 6s — só para confirmação, nunca para erro que bloqueia.
- **Cartão:** borda decorativa e sombra de repouso. Clicável: o link do título cobre o cartão inteiro, com um único ponto de Tab; no hover a sombra sobe e a borda escurece.
- **Cartão de curso:** mídia 16:9 com tags por cima; selos (nível, modalidade); título; descrição cortada em 3 linhas; "A partir de" + preço em 900 + "/mês"; faixa verde "Quero me inscrever".
- **Número em destaque:** número grande em `primary`, peso 900, com rótulo abaixo; o rótulo vem primeiro no HTML para o leitor de tela.
- **Título de seção:** sobretítulo vermelho em caixa-alta, título, subtítulo cinza; alinhado à esquerda ou centralizado.
- **Navbar:** faixa fina em `footer-red` com links utilitários; barra branca com logo, links principais (visíveis a partir de 1024px) e o botão verde "Inscreva-se". Fica fixa no topo.
- **Hero:** fundo `primary-dark`, título em 900, texto em `ink-inverse-muted`, botão verde grande + link claro. Forma decorativa em `brand-red` é permitida aqui.
- **Rodapé:** fundo `footer-red`, logo branca, colunas de links claros, linha final com direitos.
- **Abas, acordeão, tabela, trilha, paginação, progresso, avatar, modal, dica, esqueleto, estado vazio:** ver o kit HTML (`phorte-design-system.html`), que tem a ficha e o HTML canônico de cada um.

## Do's and Don'ts

- **Faça:** usar `primary` e `secondary` para tudo que carrega texto ou é clicável.
- **Não faça:** botão, selo ou texto pequeno sobre `brand-red` ou `brand-green`.
- **Faça:** verde só na ação de conversão; vermelho na ação principal.
- **Não faça:** dois botões primários lado a lado.
- **Faça:** foco visível em tudo; anel claro sobre fundo escuro.
- **Não faça:** remover o contorno de foco ou usar só cor para indicar estado.
- **Faça:** controles com no mínimo 44×44px.
- **Não faça:** texto menor que 12px, itálico, pesos fora de 400/500/600/700/900.
- **Faça:** escrever tudo em pt-BR, inclusive textos para leitor de tela.
- **Não faça:** inventar números institucionais, notas do MEC, preços ou datas — use marcador até ter o dado real.
- **Faça:** usar só a escala de espaçamento e os três breakpoints (768 e 1024px).
- **Não faça:** valores de cor soltos no código: sempre o token.
