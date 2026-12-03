# Estudo de design das landing pages aprovadas: o "jeito Phorte" de fazer LP

> Levantamento feito em 03/12/2026 na branch `claude/lps-registro-pikler`, a partir do código, do histórico do Git, dos READMEs, dos pacotes de Elementor/WordPress e das páginas publicadas.
> Os caminhos são relativos à raiz do repositório. "L" indica a linha.

## 1. Resumo executivo

- **Quem faz.** O repositório tem 193 commits: 174 de `srbunnie`, 16 de `marcelo vignola coelho` (quase todos merges de PR) e 3 de `MarketingPhorte`.
  - Desde outubro, quase todo commit de página nova tem o trailer `Co-Authored-By: Claude …`: 29 de Opus 5.5, 29 de Sonnet 5.5 e 6 de Sonnet 5.
  - O Codex aparece só em nomes de branch e de PR, por exemplo `codex/index-pos-redesigns` (PR #15), `codex/pikler-fotos-docentes` (PR #16) e "Codex/inclusao grade professores (#2)".
  - A rotina é sempre a mesma: um humano traz o card do ClickUp, a copy e as fotos; um agente constrói a prévia estática; o card devolve comentários; o agente faz uma rodada por comentário.
- **Não existe um único "visual Phorte".** Há três famílias visuais estáveis, cada uma ligada a uma frente:
  1. **Pós Phorte "acolhedora"**, usada nos redesigns de Pikler e Registro aprovados nesta semana: Poppins, fundo creme, terracota, sálvia e musgo, formas orgânicas.
  2. **Design System Phorte vermelho** (`phorte.css`), usado em Punta e na Educação Física Internacional: Poppins com Barlow Condensed, vermelho `#D42B2B` com contraste AA, raio de 8px, mobile-first em rem.
  3. **Eventos/Cursos Livres**: um template escuro gerado por script, com um acento por evento.
  - As páginas de agosto (Pedagogia, Celpe-Bras, TRADUSHOW, Bolsas, USCS) têm cada uma sua própria paleta e fonte. São a fase "sem sistema".
- **O que se repete e já é padrão de fato:**
  - prévia estática no GitHub Pages;
  - entrega em widget HTML do Elementor com imagens da biblioteca de mídia (`/wp-content/uploads/AAAA/MM/`);
  - WebP de até 200 KB;
  - CTA único e repetido (hero, meio, investimento, barra fixa);
  - `prefers-reduced-motion`;
  - tipografia fluida com `clamp()`;
  - "reveal" no scroll;
  - FAQ ou módulos em acordeão;
  - docentes com foto real;
  - nenhum rastreamento nem formulário real no código (fica com o WordPress).
- **Para as próximas LPs de Pós**, a base deve ser o par Pikler/Registro de dezembro (seção 9). A embalagem de entrega deve vir de Punta/EFI: CSS com escopo, gerado por script.

## 2. Páginas estudadas

Critério: status "Concluído" ou "Publicado" no `index.html` da raiz (L520–L1010), mais os 2 redesigns aprovados nesta semana. Ficaram de fora as ferramentas que não são LP (Portal do Egresso, FAQ, Políticas, Consulta de diplomas, Price Card), citadas só quando ajudam a explicar algo.

| Pasta / arquivo | Criada → última alteração | Autor / agente | Status | Família visual |
|---|---|---|---|---|
| `Pos/educacao-infantil-pikleriana/redesign-curso-claude/` | 30/11 → 01/12/2026 (10 commits) + pacote WP em 03/12 | srbunnie + Claude Opus 5.5 | Aprovado; publicado em posphorte.com.br (post 2101) | Pós acolhedora |
| `Pos/registro-e-documentacao/redesign-curso/index.html` | 23/10 (importação MarketingPhorte) → 02/12/2026 (9 commits) | srbunnie + Claude Opus 5.5 | Aprovado; publicado em posphorte.com.br | Pós acolhedora |
| `Pos/educacao-fisica-internacional/` | 14 → 15/10/2026 (4) | srbunnie + Claude Opus 5.5 | Publicado | DS vermelho |
| `Cursos-Livres/congresso-punta/` | 13 → 14/10/2026 (4) | marcelo/srbunnie + Claude Opus 5.5 | Publicado (phorte.com/es) | DS vermelho |
| `Cursos-Livres/{meeting-de-corrida, encontro-futebol-futsal, mecanica-na-musculacao, encontro-pikler, encontro-phorte}/` | 07 → 08/10/2026 (2 cada) | marcelo (PR #3)/srbunnie; gerado por `scripts/refine-event-lps.cjs` | Concluído | Eventos |
| `Cursos-Livres/cursos-livres-phorte/cursos-phorte/` | 27/10/2026 (4) | marcelo/srbunnie + Claude Opus 5.5 | Concluído | DS vermelho "light" |
| `Cursos-Livres/cursos-livres-phorte/black-friday/` | 27/10/2026 (1) | marcelo (PR #9); build React/Vite | Concluído | (build fechado) |
| `Cursos-Livres/tradushow/index.html` | 13 → 21/08/2026 | srbunnie + Claude Sonnet 5 | Concluído | Própria (escura, tech) |
| `Pos/pos-em-educacao/index.html` | 20 → 21/08/2026 (6) | srbunnie | Concluído | Própria (vermelho/Montserrat) |
| `Pos/medicina-do-esporte/index.html` | 28/08 → 04/09/2026 (2) | srbunnie, PR "Codex" #2 | Concluído | Vermelho simples |
| `Pos/preparatorio-celpe-bras/index.html` e `index-branco.html` | 14 → 21/08/2026 | srbunnie | Concluído | Própria (navy/coral) |
| `Pos/educacao-infantil-pikleriana/index.html` (Live) + `obrigado.html` | 18 → 21/08/2026 | srbunnie | Concluído | Própria (sálvia) |
| `Pos/registro-e-documentacao/registro-e-documentacao-live/` (+ agradecimento) | 12 → 17/08/2026 (8) | srbunnie, marcelo | Concluído | Própria (roxo/terracota) |
| `Graduacao/pedagogia/index-claro-2027-1.html` (+ `-2026-2`, `-design-system`) | 12/08 → 13/10/2026 (cerca de 16 reais) | srbunnie + Claude Sonnet 5 | Concluído | Própria (vermelho/amarelo) |
| `Graduacao/bolsas sociais/` e `bolsas sociais Escola Aberta/` | 27/08 → 25/09/2026 | srbunnie | Concluído | Tokens tipo shadcn |
| `Graduacao/aula-inaugural-gestao/` | 12 → 21/08/2026 | srbunnie | Concluído | Própria (vermelho vivo) |
| `USCS/formacao-em-futebol-e-futsal/` | 12/08/2026 | srbunnie | Concluído | Própria (editorial P&B/vermelho) |

**Nota sobre as datas.** O repositório foi iniciado em 12/08/2026 (`chore: initialize landing pages workspace`). As páginas de agosto vieram migradas de trabalho anterior, então o histórico delas começa "pronto". Também há commits duplicados com hashes diferentes, por exemplo `b0f6165`/`c614f8b`, consequência de uma reescrita de histórico. O `--follow` conta esses commits em dobro.

## 3. Linha do tempo da evolução visual

1. **Agosto/2026: uma página, um estilo.** Cada LP define a própria paleta e a própria fonte.
   - Registro Live: roxo `#a40da2` e laranja `#ed6800`, depois refinados para `#7B3F78`/`#D9825B` (`style: refine purple and terracotta palette`, 515bf4c). Usa Manrope e Patrick Hand.
   - Pikler Live: verde `#244332` e sálvia `#C6D3BE`, com cor de campanha `#c4d4c0` (`Pos/educacao-infantil-pikleriana/README.md`).
   - Celpe-Bras: navy `#0b1020` e coral `#f24747`, com Inter e Plus Jakarta Sans.
   - TRADUSHOW: fundo `#06070a` e acentos `#4da3ff`/`#7b61ff`/`#4fffe0`, com Space Grotesk e Inter.
   - Pedagogia: `#c92d2d` com amarelo `#f5c542`, Montserrat e Inter.
   - USCS: `#C8102E` sobre `#0A0A0A`, com 7 famílias de fonte.
   - Entrega em fragmentos (`01-header.html`, `02-formulario.html`, `03-principal-conteudo-final.html`) para colar em vários widgets, com o formulário nativo do Elementor no meio (`Pos/registro-e-documentacao/elementor-principal/`, `Graduacao/pedagogia/implementacao/elementor/README.md`).
2. **Final de agosto: tokens aparecem.** Bolsas Sociais e Aula Inaugural trazem tokens semânticos no estilo shadcn: `--background:#fafafa`, `--primary:#e64242`, `--primary-dark:#b91c1c`, `--accent:#ffd13f` e `--radius-*` (`Graduacao/bolsas sociais/index.html`). É o embrião do DS vermelho.
3. **07–08/10: geração por script.** Os 5 eventos saem de um único template (`scripts/refine-event-lps.cjs`) com uma tabela de paletas, cada uma só com `--page`, `--ink`, `--accent`, `--muted` e `--line`. Por exemplo, Corrida usa `#07111d`/`#00f25b` e Pikler usa `#f7f0e5`/`#a34250`. O CSS fica isolado em `.event--run`, entre outros, e é entregue em `elementor/elementor-ready.html`.
4. **13–15/10: Design System Phorte oficial.** `phorte.css` é "kit oficial do Design System (copiado sem alterações)" (`Cursos-Livres/congresso-punta/README.md` L47; referência: phorte-design-system.vercel.app).
   - Tem tokens com contraste anotado (`--primary:#D42B2B /* 5,02:1 */`, `phorte.css` L19), alvo de toque de 44px (L82) e escala de espaço Tailwind.
   - Punta e EFI acrescentam uma camada `--lp-*` (Barlow Condensed para títulos, `--lp-rojo:#E64242`, `--lp-noche:#140807`; `Cursos-Livres/congresso-punta/styles.css` L6–L19).
   - Novidade de entrega: `elementor/generar.js` gera `widget-html.html` com escopo `#lp-punta`/`#lp-pos-ef`, template Elementor Canvas e URLs da mídia do WordPress.
   - A regra "WebP ≤ 200 KB" passa a constar nos READMEs.
5. **24–25/11: primeira tentativa de redesign das Pós (Codex).** Branches `codex/*`: "simplify Phorte course landing pages" (8a325c1) e "isola redesign das duas paginas de pos" (b35e5f9). Essa versão foi depois descartada e foi para `cancelados/` (901a08d, "versão alternativa PR #13"), que foi removida em 9004c4e.
6. **30/11–03/12: redesigns aprovados (Claude).** Pikler e Registro são reconstruídos sobre o sistema visual da página de Psicomotricidade (posphorte.com.br/pos-graduacao/educacao-psicomotora/).
   - Sequência de seções: conceito → na prática 01–04 → como você vai aprender → módulos → para quem é → docentes → investimento.
   - Paleta quente, idêntica nos dois (`:root` igual nos dois arquivos).
   - Cerca de 10 rodadas em 3 dias, guiadas pelos comentários do card (Brenda) e por fotos do Drive.
   - Entrega: `wordpress/*-lp-wordpress.html` para o widget HTML, com imagens em `/wp-content/uploads/2026/12/`, mais backup do post anterior (`wordpress/backup-post-2101-antes-redesign.json`).

## 4. Processo de criação (como uma LP aprovada nasce)

Reconstruído a partir dos READMEs de `redesign-curso-claude/README.md`, `registro-e-documentacao/redesign-curso/README.md`, `congresso-punta/README.md` e `educacao-fisica-internacional/README.md`, e das mensagens de commit.

1. **Card do ClickUp com a solicitação.** Exemplos: Pikler `17tjca23vgv`, Registro `17tjca23vq3`, Pedagogia `86aj7trg0`, Medicina do Esporte `86ak53vvf` e EFI "Site unificado FITNESSLINK".
2. **Copy em Google Docs/Markdown**, aplicada a 100%. O Pikler registra "conferência automática frase a frase" e corrige erros da copy ("Pikker" → "Pikler").
3. **Referência visual explícita.** Pós: a página de Psicomotricidade. EFI: a LP de Punta. Eventos: o site anterior do evento. Pedagogia: a página Elementor 58472.
4. **Fontes de imagem, nesta ordem de preferência:**
   1. fotos enviadas pela equipe (Drive, pasta DOCENTES);
   2. fotos já publicadas no site institucional (`assets/site/2024-08-prof-final-*.webp`);
   3. foto de banco;
   4. imagem gerada por IA, só quando não há foto real, e substituída assim que chega uma foto real (README Pikler, "Ajustes do card").
   - Retoques são feitos no Magnific com máscara (commit 8ce2a28, remoção do cubo de madeira). Fotos foram ampliadas por IA na EFI (README L60).
   - O Canva aparece como origem de material (pastas `canva-exports/` removidas em 9004c4e). O Figma só aparece em referências do Price Card USCS.
5. **Prévia estática.** Pasta própria, `index.html` com `styles.css` ou CSS embutido, vista no GitHub Pages (`srbunnie.github.io/lp-phorte/…`) e listada no índice da raiz com status.
6. **Rodadas de revisão pelo card.** Um commit por comentário, com mensagem descritiva em português, por exemplo "Pós Pikleriana: 'Para quem é' no formato da Pós em Registro e bloco 'Por dentro do curso' centralizado" (357d5e0). O README da pasta ganha uma seção datada para cada rodada.
7. **Verificação automática.** Responsividade medida em 360, 390 e 768px, sem rolagem horizontal e com texto de no mínimo 12px (README Pikler, "Revisão de responsividade").
8. **Pacote de produção.** Imagens sobem para a mídia do WordPress; o HTML é gerado com as URLs absolutas e colado num widget HTML; SEO fica no Yoast/plugin, nunca nas `<meta>` do widget (Punta README L29–L42). Quando a página substitui uma existente, o post anterior ganha backup em JSON.
9. **Organização final.** Versões não usadas vão para `cancelados/` e depois são removidas (901a08d → 9004c4e). O índice é atualizado.

**Iterações típicas.** Eventos: 2 rodadas. Punta/EFI: 4. Redesigns de Pós: 9 a 10 em 3 dias. Pedagogia: cerca de 16 em 2 meses, com 3 variantes publicadas lado a lado.

## 5. Estrutura: ordem das seções

### 5.1 LP de curso de Pós (padrão consolidado em Pikler e Registro)

| # | Seção (id) | Pikler (`redesign-curso-claude/index.html`) | Registro (`redesign-curso/index.html`) |
|---|---|---|---|
| 1 | Hero com H1 "Pós-Graduação em" (pré-título) + nome do curso, lede, pills de status da turma, CTA e foto em blob | `#hero` L17 | `#hero` L796 |
| 2 | Informações rápidas: 3 itens com ícone (carga horária, modalidade, e-MEC) | `.quickinfo` L46 | `.quickinfo` L838 |
| 3 | Conceito: texto + foto com moldura e sombra rotacionada | `#conceito` L69 | `#conceito` L861 |
| 4 | Apresentação em vídeo | `#apresentacao` L88 | (vídeo dentro de conceito) |
| 5 | Na prática / transformação: 4 verbos numerados 01–04 | `#na-pratica` L102 | `#transformacao` L886 |
| 6 | Metodologia: "Como você vai aprender" | `#metodologia` L126 | `#metodologia` L940 |
| 7 | Programa: módulos em acordeão + contadores (8 módulos / 380h / 18 meses) | `#programa` L164 | `#curriculo` L989 |
| 8 | Avaliação / certificação | `#avaliacao` L251 | `#certificacao` L1058 |
| 9 | Para quem é: foto com áreas em etiquetas | `#para-quem-e` L274 | `#para-quem-e` L1081 |
| 10 | Corpo docente: coordenação em destaque + grade | `#docentes` L300 | `#docentes` L1111 |
| 11 | Depoimentos em vídeo (horizontais + shorts) | `#depoimentos` L405 | `#depoimentos` L1185 |
| 12 | Investimento: citação + painel de preço escuro | `#investimento` L433 | `#investimento` L1206 |
| — | Barra de CTA fixa (desktop pill + mobile botão) | L457 | L1236 |

Não há FAQ nem CTA final separado. O painel de investimento faz o papel de fechamento. Header e footer ficam com o tema do WordPress, que a página publicada mantém.

### 5.2 Outras estruturas recorrentes

- **Página-vitrine / campanha** (Punta, EFI): `header.lp-topo` próprio → hero → cards de cursos → como funciona/condição → prazo (contagem regressiva) → `footer.lp-rodape` próprio. Usa template Canvas, sem o header do tema.
- **Graduação** (`Graduacao/pedagogia/index-claro-2027-1.html`): a mais longa, com 17 seções: início → faixa de informações → sobre → modalidade → diferenciais → carreira → salários → para quem → coordenação → professores → depoimentos → grade → inscrição (formulário) → FAQ → CTA final.
- **Evento** (5 Cursos Livres): uma tela só (`.event-frame`, `min-height:100svh`) com header, hero (data, local, CTA) e footer, sem JS.
- **Curso livre USCS** (`USCS/formacao-em-futebol-e-futsal/index.html`): hero → faixa de informações → importância → professor → aprendizados → programa → público → certificado → inscrição → FAQ → CTA final.

**O que se repete em todas as LPs de curso:** hero com CTA acima da dobra → faixa curta de dados (carga, modalidade, início) → valor/conceito → programa → público → docentes → prova social → oferta ou inscrição. O FAQ só aparece em Graduação e USCS.

## 6. Design tokens

### 6.1 Pós acolhedora (padrão para Pós): `redesign-curso-claude/styles.css` L6–L46 (idêntico em `redesign-curso/index.html` L18)

| Papel | Token | Valor |
|---|---|---|
| Fundo base / papel / areia | `--off-white` / `--paper` / `--sand` | `#FBF8F4` / `#F5F0E8` / `#EEE4D8` |
| Terracota (CTA, eyebrow) | `--rosa` / `--rosa-deep` / `--rosa-ink` / `--blush` | `#C97F72` / **`#A8594B`** / `#8F4A3D` / `#F3DAD4` |
| Sálvia / musgo (superfícies escuras) | `--salvia-pale` / `--salvia` / `--salvia-deep` / `--musgo` / `--musgo-deep` | `#E5E9DE` / `#8B9A7C` / `#5F6E52` / **`#3E4A36`** / `#313B2B` |
| Mel (pontos, destaque) | `--mel-pale` / `--mel` / `--mel-deep` | `#F4E6CF` / `#D9A86C` / `#8E6326` |
| Texto | `--ink` / `--ink-soft` / `--ink-mute` | `#2B2A28` / `#5C5A55` (corpo) / `#8C8880` |
| Linhas | `--line` / `--line-soft` | `rgba(43,42,40,.10)` / `.06` |
| Sombras | `--shadow-soft` / `--shadow-hover` / `--shadow-cta` | `0 20px 48px rgba(60,45,35,.08)` / `0 26px 56px …13` / `0 12px 28px rgba(168,89,75,.26)` |
| Fonte | `--ff` | `'Poppins',system-ui,sans-serif`, pesos 400–800 |
| Easing | `--ease` | `cubic-bezier(.22,.61,.36,1)` |
| Largura | `--container` | `1240px` |
| Respiro | `--pad-x` / `--pad-section` | `clamp(20px,5vw,64px)` / `clamp(64px,8.5vw,128px)` (56px até 640px) |
| Raios | `--radius-card` / `--radius-pill` | `24px` / `999px`; painel de investimento `32px`; blob `42% 58% 60% 40% / 46% 42% 58% 54%` |

**Escala tipográfica** (L72–L83): `h1 clamp(2.05rem,3.7vw,3.35rem)/1.1`; `h2 clamp(1.65rem,3.5vw,2.7rem)/1.16`; `h3 clamp(1.05rem,1.5vw,1.25rem)/1.32`; `p clamp(1rem,1.05vw,1.08rem)`, `line-height:1.7`.
- Títulos em peso 600, `letter-spacing:-.015em` e `text-wrap:balance`.
- Eyebrow com `.76rem`, peso 700, `letter-spacing:.13em`, caixa-alta e traço de 22px antes.

**Breakpoints** (desktop-first, `max-width`): 1180, 1100, 980, **900** (vira 1 coluna), **760** (troca a barra fixa), **640** (ajustes de celular), 400, 380. Também usa `(hover:none)` e `(prefers-reduced-motion: reduce)`.

### 6.2 Design System vermelho: `Cursos-Livres/congresso-punta/phorte.css` L1–L118 (idêntico em `Pos/educacao-fisica-internacional/phorte.css`)

- **Cores.** Superfícies `--background:#FAFAFA` e `--foreground:#1A1A1A`. O vermelho de marca `--brand-red:#E64242` é "DECORATIVO, nunca fundo de texto pequeno" (L12). A ação usa `--primary:#D42B2B` (5,02:1), `--primary-dark:#A81E1E` (7,32:1) e `--secondary:#0B8434`. O anel de foco é `--footer-red:#7D1B1B`.
- **Tipografia.** `--fonte: "Poppins", "Poppins Fallback"`, com `@font-face` de fallback que ajusta a métrica do Arial (`size-adjust:111.8%`). Escala: títulos 2.25/3rem, 1.875/2.25rem e 1.5/1.875rem; corpo 1rem/1.625; rótulo mínimo **0.75rem (12px)**. Display da LP: Barlow Condensed 600–900.
- **Espaço e forma.** Espaço `--espaco-*` na escala do Tailwind; `--alvo-toque:2.75rem` (44px). Raio-base `--radius:.5rem`: controle 8px, campo 6px, cartão 12px. Sombras `--sombra-repouso/hover/flutuante/sobreposicao` no padrão do Tailwind. `--container-pagina:1320px`. Camadas `--z-*` com nomes.
- **Breakpoints.** Mobile-first: `min-width:48rem` e `64rem`.

### 6.3 Eventos: `scripts/refine-event-lps.cjs`

São apenas 5 variáveis por evento (`--page`, `--ink`, `--accent`, `--muted`, `--line`), Poppins e `max-width:1320px`, com breakpoints 960/540px e raio de 8px.

### 6.4 Valores comuns a quase todas as páginas

- **Poppins** em 17 das 26 páginas levantadas (as exceções são Celpe, TRADUSHOW, Pedagogia, Aula Inaugural e USCS).
- `border-radius:999px` para pills e botões.
- `clamp()` na tipografia: de 4 ocorrências (Aula Inaugural) a 74 (Pikler).
- Vermelho Phorte próximo de `#E64242` como cor de marca.
- `prefers-reduced-motion` em 19 das 26 páginas.

## 7. Componentes recorrentes

| Componente | Implementação de referência | Detalhes |
|---|---|---|
| **Botão primário** | `a.btn.btn-primary`: `redesign-curso-claude/styles.css` L129–L140 | `min-height:56px`, `padding:15px 32px`, pill, peso 700, seta SVG que desliza 3px no hover, `translateY(-2px)`. Variante `btn-light` (creme sobre escuro). DS vermelho: `.ph-btn` com `min-height:44px` e `--lg` de 48px (`phorte.css` L204, L236). |
| **Texto do CTA** | — | "Garantir minha vaga" (Pós; o mesmo da Psicomotricidade), "Pré-inscrição" (EFI), "Quero me inscrever" e variações. Sempre um texto só por página. |
| **Status pills** | `.hero-status li.hot / .go` (Pikler L22–L25) | "Inscrições abertas para a turma 2027/01" e "Início das aulas em 13/03/2027". Os comentários do card proibiram urgência falsa ("Turma confirmada", "últimas 10 vagas"). |
| **Selo circular** | `.badge-vagas` L198–L204 | 104px (84px no celular), terracota, anel tracejado a 7px, animação `drift`. |
| **Eyebrow** | `.eyebrow` L79–L89 | Variantes `salvia`, `mel` e `on-dark`. |
| **Faixa de dados** | `.quickinfo` L218–L231 | 3 colunas com divisória de 1px; no celular, ícone de 48px à esquerda. |
| **Acordeão de módulos** | `[data-module]`, `[data-toggle]` (JS em `index.html` L484–L493) | `role="button"`, `tabindex="0"` e `aria-expanded`; Enter/Espaço; um aberto por vez; `max-height` animado. FAQ em Pedagogia/USCS/Celpe usa `<details>`. |
| **Card de docente** | `<details class="faculty-card">` (Pikler L308–L330) | Foto 4:5 em WebP; "Ver trajetória/Fechar trajetória" abre a bio sem JS; fallback com iniciais coloridas se a imagem falhar. Coordenação em destaque (`.lead`). No celular, vira lista compacta de foto 76px + nome. |
| **Vídeo do YouTube** | `button.yt[data-yt]` (Pikler L413–L425, JS L495–L505) | Facade com capa WebP local (`assets/yt/<id>.webp`); o iframe `youtube-nocookie` com `autoplay` só carrega no clique. Shorts com `.yt.short` vertical. Registro usa `<iframe loading="lazy">` direto (L877, L1193). |
| **Carrossel de depoimentos** | Pikler `styles.css` L882 (até 640px) e L915 (até 900px) | `scroll-snap-type:x mandatory`, cartões a 84%/58%, dica "Deslize para ver mais". |
| **Painel de investimento** | `.invest-panel` L464–L482 | Fundo `--musgo`, raio de 32px, preço `clamp(2.8rem,5.2vw,4rem)` com `tabular-nums`, taxa de inscrição, pill de início com ponto `--mel`, botão em largura total. |
| **Barra de CTA fixa** | `.sticky-cta` / `.sticky-cta-mobile` L487–L511 | Desktop: pill musgo de até 980px com nome do curso + início + botão. Mobile: botão terracota em largura total. Aparece fora do hero e some ao chegar no investimento (IntersectionObserver em `#hero` e `#investimento`). Respeita `env(safe-area-inset-bottom)` e reserva `padding-bottom:88px`. Em Punta: `.lp-barra` (`styles.css` L313–L320). |
| **Formas orgânicas** | `.blob`, `.morph`, `.hero-ring`, `.dot-deco`, `.hero-wave`, `.brush-divider` (L107–L154, L181–L213) | Blob com raio assimétrico animado (18s), anéis SVG tracejados, pontos coloridos que flutuam (`drift`, de 8 a 13s), onda dupla na saída do hero, pinceladas entre seções. É a assinatura da Pós. |
| **Reveal** | `.js .reveal` / `.reveal-scale` + `.stagger>*{transition-delay:calc(var(--i)*90ms)}` (L100–L105) | A classe `js` entra no `<html>` antes do CSS (Pikler `index.html` L6). O IntersectionObserver (`threshold:.15`) tem uma salvaguarda que mostra tudo depois de 2,5s. Sem JS, o conteúdo fica visível. |
| **Palavras de fundo** | `.concept-bg-words` L237–L244 | Palavras gigantes com `opacity:.06`. |

## 8. Responsividade, acessibilidade e restrições técnicas

### 8.1 Mobile

Abordagem da Pós: desktop-first com cerca de 25 blocos `@media`, sendo a revisão de celular um bloco à parte (`styles.css` L811 em diante, "MOBILE — revisão de responsividade e uso"). No celular:

- o hero mostra copy e CTA antes da imagem, e o CTA ocupa a largura toda;
- grades viram 1 coluna em 900px;
- docentes viram lista;
- depoimentos viram carrossel;
- o hover é desligado com `(hover:none)`;
- `touch-action:manipulation` e `-webkit-tap-highlight-color:transparent` nos elementos clicáveis;
- `viewport-fit=cover`.

O DS vermelho é mobile-first em rem (`min-width:48rem/64rem`).

### 8.2 Acessibilidade

| Item | Como está |
|---|---|
| Alvo de toque | 56px nos botões da Pós, 54px no CTA móvel, 44px de mínimo no DS (`--alvo-toque`) |
| Texto mínimo | 12px: regra declarada no DS (`--text-rotulo`) e verificada nos redesigns |
| Foco | `:focus-visible` com `outline:2px solid var(--rosa-deep)` e `outline-offset:3px` (L95) |
| Alt | 32 de 32 imagens com `alt` no Pikler. Decorativas usam `alt=""` + `aria-hidden`; docentes usam o nome; o hero tem descrição ("Criança pequena explora com as mãos uma caixa de madeira…") |
| Movimento | Todas as animações são desligadas em `prefers-reduced-motion` (L121–L124) |
| Contraste | O DS documenta a razão de cada cor. A Pós não documenta: `#A8594B` com texto `#FBF8F4` dá 4,73:1 (AA para texto normal, mas cai para 4,41:1 sobre `--paper #F5F0E8`); `--ink-soft #5C5A55` sobre `#FBF8F4` dá 6,51:1 |

### 8.3 Restrições técnicas recorrentes

1. **Imagens WebP de até 200 KB.** Regra explícita desde outubro (EFI README L58, Pedagogia `elementor/README.md` L10, commit 100f5a8). Hoje o maior arquivo em `Pos/registro-e-documentacao/redesign-curso/img/` tem 199.390 bytes. Páginas de agosto ainda descumprem a regra: 12 arquivos acima de 200 KB em `Pos/registro-e-documentacao/registro-e-documentacao-live/assets/`.
2. **Imagens locais, nunca hotlink, na prévia** (README Pikler, "Imagens em WebP"). Na produção, usar URLs da mídia do WordPress (`https://posphorte.com.br/wp-content/uploads/2026/12/…`).
3. **Elementor.** Até agosto, a página era dividida em vários widgets em volta do Form nativo. Desde outubro, vai num único widget HTML.
   - Punta/EFI: CSS com escopo `#lp-punta` e zera o padding do container com `.elementor-widget-html:has(#lp-punta)` (`elementor/widget-html.html`).
   - Eventos: escopo `.event--run`.
   - Pós de dezembro: documento HTML completo com `:root` global (`wordpress/pikler-lp-wordpress.html` L1–L60). Veja a seção 10.
   - Uso de `!important` em imagens para vencer o tema (`.hero-photo`, `.concept-photo`, L194–L197, L252).
4. **Header e footer.** As Pós mantêm os do tema posphorte. Campanhas usam Elementor Canvas e trazem os próprios (Punta README L31).
5. **Formulários.** Na prévia, só demonstrativos ou link externo. Pós: `inscricao.posphorte.com.br/inscricao/pre-cadastro/<slug>/<id>/1` (Pikler: 4740). Graduação: Form nativo do Elementor (`pedagogia_2027_1`, ações Collect Submissions + Email, CRM pendente).
6. **Rastreamento.** Nenhuma página aprovada tem GTM, GA4, RD ou pixel no código, por política (`README.md`, "Escopo dos arquivos"; `docs/orientacoes-criacao-landing-pages-phorte.md` L70–L78). Fica com o WordPress (EFI README L52–L54, "GTM/GA4 a configurar").
7. **SEO.** `<title>` e `<meta description>` só na prévia; na produção, vão no Yoast.

## 9. O padrão consolidado: o "jeito Phorte"

1. **Comece pelo card e pela página de referência.** Uma LP aprovada sempre tem um card no ClickUp, uma copy fechada e uma página de referência nomeada. A copy é aplicada a 100% e conferida.
2. **Use a família visual da frente**, não invente uma nova: Pós → paleta acolhedora; Cursos Livres/campanhas → DS vermelho; eventos → template de eventos.
3. **Estrutura fixa por tipo de página** (seção 5). Na Pós: hero → dados → conceito → prática 01–04 → método → módulos → certificação → público → docentes → depoimentos → investimento → barra fixa.
4. **Um CTA, repetido.** Mesmo texto e mesmo destino no hero, no meio, no investimento e na barra fixa. A barra some no hero e no investimento.
5. **Prova real.** Docentes com foto real 4:5 e bio expansível; depoimentos em vídeo de alunos; nada de selo ou urgência inventados.
6. **Movimento discreto e desligável.** Reveal com stagger de 90ms, formas que flutuam devagar (8 a 22s) e tudo desligado em `prefers-reduced-motion`.
7. **Mobile verificado por medição**: 360/390/768px, sem rolagem horizontal, texto ≥ 12px, alvo ≥ 44px.
8. **Entrega dupla**: prévia no GitHub Pages e HTML único para o widget do Elementor, com imagens WebP de até 200 KB na mídia do WordPress.
9. **Histórico legível.** Um commit por pedido, em português, com o nome da página no início. README datado por rodada. Sobras vão para `cancelados/` e depois são apagadas.

## 10. Divergências e inconsistências entre páginas

1. **Duas cores de CTA "Phorte" convivem, e um README descreve a errada.** Os READMEs dos redesigns dizem "acentos terracota com CTA vermelho", mas o botão real é terracota `#A8594B` (`a.btn-primary`, `styles.css` L135). No resto do repositório, o "vermelho Phorte" aparece em 8 tons:

   | Tom | Onde |
   |---|---|
   | `#E64242` | Bolsas, Medicina, DS |
   | `#D42B2B` | DS, ação |
   | `#c92d2d` | Pedagogia |
   | `#c92e33` | Cursos Phorte |
   | `#f24747` | Celpe |
   | `#f20b18` | Aula Inaugural |
   | `#C8102E` | USCS |
   | `#F23D43` | Eventos |

   Só o DS documenta qual tom serve para texto e qual é decorativo.
2. **Fontes.** Poppins é a regra, mas há Montserrat + Inter (Pedagogia), Montserrat + Poppins (Pós em Educação), Inter + Plus Jakarta Sans (Celpe), Space Grotesk + Inter (TRADUSHOW), Outfit/Inter/Poppins (Bolsas), Barlow Condensed (Punta/EFI) e 7 famílias na USCS. Mesmo dentro da Pós, a Psicomotricidade e os redesigns usam só Poppins, enquanto a EFI usa Barlow Condensed.
3. **Embalagem de produção.**
   - Punta/EFI têm um gerador (`elementor/generar.js`), CSS com escopo e aviso "No editar a mano".
   - Os pacotes de Pikler e Registro de dezembro são o documento inteiro (`<!DOCTYPE html>`, `<head>`, `:root` global e reset `*{margin:0}`) colado no widget. Isso pode vazar estilo para o header e o footer do tema.
   - O Registro tem `<script>` antes de `<head>` (`wordpress/registro-lp-wordpress.html` L3).
   - Não há gerador: as URLs da mídia foram trocadas à mão.
4. **Vídeos.** Pikler usa facade com capa local e iframe sob clique (leve, sem cookies até o clique). Registro usa iframes diretos com `loading="lazy"` (5 iframes, L877–L1196). Duas páginas da mesma família e da mesma semana usam soluções diferentes.
5. **Destino do CTA.**
   - Pikler aponta para o pré-cadastro externo (7 links para `inscricao.posphorte.com.br` no pacote do WordPress).
   - Registro não tem nenhum link externo de inscrição: todos os CTAs vão para `#investimento`, inclusive o botão do próprio painel de investimento (`redesign-curso/index.html` L807, L1049, L1213, L1227).
   - Na página publicada, o visitante não tem para onde ir. Além disso, a faixa "Prévia para validação · Faculdade Phorte" (L793) foi junto para o pacote do WordPress e aparece na página publicada.
6. **Breakpoints e larguras sem padrão.**

   | Página | Breakpoints | Container |
   |---|---|---|
   | DS | 48/64rem, mobile-first | 1320px |
   | Pós | 900/760/640px | 1240px |
   | Eventos | 960/540px | 1320px |
   | Celpe | 980/680px | — |
   | Bolsas | 1023/720px | 1280px |
   | Pós em Educação | 1024/767px | 1180px |
   | Registro Live | 820/560px | — |

7. **Raios.** DS: botão 8px, cartão 12px. Pós: botão pill, cartão 24px, painel 32px. Pedagogia: 12 a 16px. Eventos: 8px.
8. **Header/footer.** As Pós dependem do tema; as campanhas usam Canvas com header próprio. Uma LP nova precisa decidir isso no começo, porque muda a altura do hero e a barra fixa.
9. **Conteúdo pendente publicado.** A biografia de Bete Godoy termina em "É coordenadora e professora da" (README Pikler, pendência conhecida). A página publicada mostra o texto truncado.
10. **Peso de imagem.** A regra de 200 KB não foi aplicada retroativamente às páginas de agosto (seção 8.3).

## 11. Recomendações: kit base de LP

### 11.1 Estrutura sugerida para o kit

```text
_kit/lp-pos/
├── README.md                 # checklist da seção 11.3 + como gerar o pacote
├── index.html                # esqueleto com as 12 seções da Pós, todas opcionais
├── styles.css                # tokens 6.1 + componentes da seção 7
├── script.js                 # reveal, acordeão, barra fixa, facade de YouTube, fallback de foto
└── elementor/generar.js      # adaptado de Cursos-Livres/congresso-punta/elementor/generar.js:
                              # escopa em #lp-<slug>, troca assets/ pela URL de uploads, remove <head>
```

### 11.2 Esqueleto mínimo

Os valores vêm de `redesign-curso-claude/styles.css`. Apenas o escopo é novo.

```html
<div id="lp-SLUG" class="lp">
  <section class="hero" id="hero">
    <div class="wrap hero-grid">
      <div class="hero-copy reveal">
        <h1><span class="h1-pre">Pós-Graduação em</span>Nome do <em>Curso</em></h1>
        <p class="hero-lede">…</p>
        <ul class="hero-status"><li class="hot">Inscrições abertas para a turma AAAA/0N</li><li class="go">Início das aulas em DD/MM/AAAA</li></ul>
        <a class="btn btn-primary" href="URL_INSCRICAO" target="_blank" rel="noopener">Garantir minha vaga</a>
      </div>
      <div class="hero-visual reveal-scale"><div class="hero-frame blob morph"><img src="…webp" alt="descrição real" fetchpriority="high"></div></div>
    </div>
  </section>
  <section class="quickinfo">…3 itens…</section>
  <!-- conceito · na-pratica · metodologia · programa · certificacao · para-quem-e · docentes · depoimentos -->
  <section class="section invest" id="investimento">…</section>
  <div class="sticky-cta" data-sticky>…</div><div class="sticky-cta-mobile" data-sticky>…</div>
</div>
```

```css
#lp-SLUG{
  --off-white:#FBF8F4; --paper:#F5F0E8; --sand:#EEE4D8;
  --blush:#F3DAD4; --rosa:#C97F72; --rosa-deep:#A8594B; --rosa-ink:#8F4A3D;
  --salvia-pale:#E5E9DE; --salvia:#8B9A7C; --salvia-deep:#5F6E52; --musgo:#3E4A36;
  --mel:#D9A86C; --ink:#2B2A28; --ink-soft:#5C5A55;
  --ff:'Poppins',system-ui,sans-serif; --ease:cubic-bezier(.22,.61,.36,1);
  --container:1240px; --pad-x:clamp(20px,5vw,64px); --pad-section:clamp(64px,8.5vw,128px);
  --radius-card:24px; --radius-pill:999px;
  font-family:var(--ff); background:var(--off-white); color:var(--ink-soft); line-height:1.7;
}
#lp-SLUG *{box-sizing:border-box;margin:0;padding:0}   /* reset só dentro do escopo */
.elementor-widget-html:has(#lp-SLUG),
.elementor-widget-html:has(#lp-SLUG)>.elementor-widget-container{margin:0;padding:0}
```

### 11.3 Checklist de criação

**Antes de começar**
- [ ] Card do ClickUp vinculado no README, com a copy final (Docs) e a página de referência nomeada.
- [ ] Família visual escolhida (Pós acolhedora / DS vermelho / evento). Não criar uma paleta nova sem pedido.
- [ ] Decidido: header/footer do tema ou template Canvas.
- [ ] Destino do CTA confirmado (URL de pré-cadastro com id), um único texto de CTA.

**Durante**
- [ ] 100% da copy aplicada e conferida; erros de digitação da copy anotados no README.
- [ ] Fotos reais do Drive (DOCENTES) primeiro, depois as do site. IA só como provisória e registrada.
- [ ] Docentes em 4:5 WebP, todas as imagens ≤ 200 KB e locais na prévia.
- [ ] Vídeos com facade (capa WebP local + `youtube-nocookie` no clique).
- [ ] Datas de turma literais ("Inscrições abertas para a turma…", "Início das aulas em…"), sem urgência falsa.

**Verificação**
- [ ] 360, 390, 768 e 1280px: sem rolagem horizontal, texto ≥ 12px, alvo ≥ 44px, CTA visível sem rolar no celular.
- [ ] Barra fixa some no hero e no investimento e não cobre o rodapé (`safe-area`).
- [ ] `prefers-reduced-motion` desliga tudo; foco visível; `alt` descritivo ou `alt=""` + `aria-hidden`.
- [ ] Nenhuma faixa de "prévia", texto "pendente" ou âncora no lugar da inscrição no pacote de produção.

**Entrega**
- [ ] Prévia no GitHub Pages + item no `index.html` da raiz com status.
- [ ] Imagens na mídia do WordPress; pacote gerado por script, com escopo e sem `<head>`.
- [ ] Backup do post anterior (JSON) quando substituir uma página existente.
- [ ] SEO no Yoast; GTM/RD/formulário configurados no WordPress (fora do repositório).
- [ ] README com uma seção datada por rodada; sobras em `cancelados/` e depois removidas.

### 11.4 Correções sugeridas nas páginas aprovadas

Não foram feitas neste estudo, que é só de leitura.

1. Registro: trocar os CTAs `#investimento` pela URL de pré-cadastro do curso e remover a `.preview-note` do pacote publicado.
2. Pikler: completar a biografia de Bete Godoy.
3. Unificar o tratamento de vídeo do Registro com o facade do Pikler.
4. Gerar os pacotes de Pikler e Registro com escopo (`#lp-pikler`, `#lp-registro`) por um `generar.js`, como em Punta/EFI.
5. Corrigir o texto "CTA vermelho" nos READMEs dos redesigns, ou decidir se o CTA da Pós deve passar ao vermelho do DS (`#D42B2B`).
