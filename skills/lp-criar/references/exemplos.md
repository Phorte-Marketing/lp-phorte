# Exemplos: campanhas especiais publicadas

Cópias de referência, só leitura, das LPs customizadas que a equipe publicou no WordPress da Pós (lidas em
2026-12-10). Cada pasta `Pos/<slug>/` tem `index.html`, `IDENTIDADE.md` (origem, fontes, cores) e `HISTORICO.md`. A
fonte de produção continua sendo o WordPress; formulários e envio de dados foram neutralizados nas cópias.

Servem para ver estrutura, ritmo de seções e acabamento de campanha especial. Cada uma tem identidade própria
aprovada para aquela campanha: copiar a paleta de uma delas para outra LP é criar campanha especial e exige
`IDENTIDADE.md` (ver [`lp-marca`](../../lp-marca/SKILL.md)). Nenhuma delas tem o selo e-MEC, que agora é obrigatório.

| Grupo | Pastas em `Pos/` | Traços |
| --- | --- | --- |
| Editorial técnico (Geist) | prescricao-de-exercicio-para-grupos-especiais-2, esg-planejamento-e-financas, gestao-escolar | Geist e Geist Mono; fundo quase preto, vermelho #DA0418 no CTA |
| Editorial técnico (Space Grotesk) | fisiologia-do-exercicio, traducao-literaria-do-ingles | Space Grotesk, Inter e IBM Plex Mono; amarelo ou laranja de apoio |
| Fitness internacional | biomecanica-e-treinamento-de-forca-para-mulheres, mba-internacional-em-gestao, mba-internacional-em-gestao-fitness-e-wellness, personal-trainer-internacional | Archivo, Manrope e JetBrains Mono; preto com vermelho #D7141A; parceiro FITNESS LINK |
| Editorial sóbrio | comportamento-organizacional | Space Grotesk, Manrope e Cormorant Garamond; azul-marinho e vinho |
| Vibrante | danca-arte-esporte-educacao, guerrero-50-anos | Anton como display; Dança com magenta e cores de apoio, 50 anos com vermelho e creme |
| Acolhedor | territorio-psicomotor, educacao-especial-inclusiva | fundo creme, Poppins ou Space Grotesk com Inter |
| Institucional leve | especializacoes-ead-educacao-fisica-phorte | fontes do sistema; vinho e rosa |

Notas da cópia:

- `guerrero-50-anos`: a versão no ar (página 62115). O endereço antigo `/50-anos/` redireciona para ela. Ela declara Anton e Manrope, mas não as carrega.
- `traducao-literaria-do-ingles`: única montada com widgets nativos do Elementor; carrossel e contador ficam parados.
- `personal-trainer-internacional`: o mapa-múndi de pontos não aparece (o código usava `atob` e foi neutralizado).
- Páginas com GSAP aparecem sem animação: o script do cdnjs foi retirado da cópia.
