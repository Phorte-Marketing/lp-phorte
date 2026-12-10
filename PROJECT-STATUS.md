# Estado do projeto

## Objetivo

Este repositório centraliza protótipos e objetos estáticos de landing pages da Faculdade Phorte, Pós Phorte, Cursos Livres e USCS para apresentação, validação e compartilhamento com stakeholders.

## Estrutura Atual e Categorias

- `Graduacao/`: Graduação Phorte (`pedagogia`, `traducao e interpretacao`, `aula-inaugural-gestao`, `bolsas sociais`, `bolsas sociais Escola Aberta`, `prototipo-pricecard`).
- `Pos/`: Pós Phorte (`pos-em-educacao`, `educacao-infantil-pikleriana`, `preparatorio-celpe-bras`, `registro-e-documentacao`, `educacao-fisica-internacional`).
- `Cursos-Livres/`: Cursos de extensão e eventos livres (`tradushow`, `congresso-punta`, `cursos-livres-phorte`).
- `USCS/`: Parceria USCS (`formacao-em-futebol-e-futsal`, `prototipo-price-card`).
- `politicas/`: Termos de uso, privacidade LGPD e cookies.
- `skills/`: Instruções de apoio, incluindo revisão e commit deste projeto.
- `index.html`: Índice central moderno com categorias coloridas, acordeões, prioridades e status.
- `SECURITY.md` e `scripts/check-sensitive-data.ps1`: Revisão de segurança contra vazamento de dados.
- `.nojekyll`: resquício do GitHub Pages; a vitrine agora é publicada no Cloudflare Pages por `.github/workflows/publicar.yml`.

## Estados e Prioridades Atuais

### Em Andamento & Destaques
- **Pós-graduações em Educação Física Internacional — Phorte + FitnessLink (2026-10-14)** — [Página-vitrine](Pos/educacao-fisica-internacional/index.html) dos 3 lançamentos (MBA em Gestão Fitness & Wellness, Personal Trainer Internacional com NASM, Biomecânica e Treinamento de Força para Mulheres), destino do QR do flyer A5, no visual da LP de campanha do Congreso de Punta. Destino: https://posphorte.com.br/pos-graduacao-educacao-fisica-internacional/ via [widget HTML do Elementor](Pos/educacao-fisica-internacional/elementor/widget-html.html). Cards e fechamento com botão Fazer pré-venda por curso/formulário único (pedido atualizado em 2026-10-15). Pendentes: subir imagens, colar o widget e SEO no WordPress ([README](Pos/educacao-fisica-internacional/README.md)).
1. **Graduação em Tradução e Interpretação** — Landing page principal de Tradução e Interpretação Português / Inglês (Turma 2027.1), pacote Elementor e documentação de implementação.
2. **LPs de gestão — primeiras versões visuais (2026-10-09)** — [Administração](Graduacao/administracao/index.html), [Marketing](Graduacao/marketing/index.html), [Processos Gerenciais](Graduacao/processos-gerenciais/index.html) e [Recursos Humanos](Graduacao/recursos-humanos/index.html) com previews estáticos, quinze seções por curso, formulários demonstrativos e pacotes Elementor. [Copys, fontes e arquitetura](Graduacao/docs/README.md). Revisão visual das novas páginas e aprovação acadêmica/comercial pendentes; sem publicação. Educação Física está fora deste escopo.

### Concluídos & Publicados
- **Cursos grátis Phorte — Congreso de Punta (2026-10-13)** — LP em espanhol com cupom de 100% em Formación Avanzada en Biomecánica e Sistemas y Métodos de Entrenamiento de Musculación, válido até 26/10/2026 12h (Brasília). Publicada em https://phorte.com/es/phorte-e-congreso-de-punta/ via [widget HTML do Elementor](Cursos-Livres/congresso-punta/elementor/widget-html.html); [versão campanha](Cursos-Livres/congresso-punta/index.html). O Congreso de Punta é só canal de divulgação.
- **Pós em Educação (Hub Geral de Cursos)** — Landing page principal dos cursos de educação refatorada em HTML puro 1:1, otimizada e responsiva.
- **Bolsas Sociais (Escola Aberta)** — Processo seletivo de bolsas em parceria com a Escola Aberta (RH, Processos Gerenciais e Marketing).
- **Medicina do Esporte (Grade de professores)** — Protótipo de carrossel do corpo docente e responsividade.
- **Bolsas Sociais (Graduação Phorte)** — Processo seletivo para bolsas sociais de até 100% (Administração, RH, Processos Gerenciais e Marketing).
- **Graduação em Pedagogia** — Versões 2026-2 e 2027-1 semipresencial, versão Design System e versão escura histórica.
- **Educação Infantil (Perspectiva Pikleriana)** — Landing page principal e página de agradecimento com grupo VIP WhatsApp.
- **Políticas de Privacidade, Cookies e Termos de Uso** — Página unificada 3-em-1.
- **TRADUSHOW — IA e Humano em Sinergia** — Landing page sobre Inteligência Artificial e mercado de tradução.
- **Preparatório Celpe-Bras** — Versões escura e clara.
- **Registro e Documentação** — Live pedagógica, agradecimento e índice.
- **Aula Inaugural de Gestão** — Página principal e bloco Elementor.
- **Formação em Futebol e Futsal** — Landing page e área de aulas/acesso liberado.

### Pausados
- **Price Card Graduação** — Componente estático de ofertas e modal de inscrição.
- **Price Card USCS** — Componente React modular de cards de preço.

## Publicação

- Repositório: https://github.com/Phorte-Marketing/lp-phorte
- Vitrine (Cloudflare Pages, com login): https://lp-phorte.pages.dev/
- A publicação deve ocorrer somente depois da revisão de segurança e autorização explícita para commit/push.

## Histórico Funcional

- Repositório Git inicializado e conectado ao GitHub.
- README de organização e convenções de nomenclatura criado.
- Índice central estático criado e alinhado ao design system Phorte.
- Projetos de Pedagogia, Registro e Documentação, Aula Inaugural, Futebol/Futsal e Price Cards migrados.
- Normalização e padronização completa de pastas (kebab-case, sem espaços e sem acentos).
- Inclusão dos projetos Celpe-Bras, Pós em Educação (Hub) e TRADUSHOW no índice.
- Atualização e validação de 100% dos links de navegação do `index.html`.
- Correção de codificação UTF-8 e atualização dos status de Pedagogia, Pikleriana, Políticas e TRADUSHOW para Concluído.
- Inclusão das landing pages de Bolsas Sociais e Bolsas Sociais Escola Aberta no catálogo central `index.html`.
