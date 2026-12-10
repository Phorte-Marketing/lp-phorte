# Plano de migração do lp-phorte

Registro das decisões tomadas com o Marcelo em dezembro de 2026, numa rodada de perguntas sobre segurança, publicação
dos protótipos e skills de criação de LPs. Este arquivo é a referência: quando o chat se perder, vale o que está aqui.

## Objetivo

Os protótipos deixam de ficar públicos no GitHub Pages. O repositório fica privado e a vitrine passa para o
Cloudflare Pages com login (Cloudflare Access). Pessoas não técnicas continuam usando o Git, e a verificação
automática segura o que for perigoso antes de publicar.

## Decisões

### Acesso e publicação

| # | Decisão |
| --- | --- |
| Q1 | A vitrine é vista por funcionários e por parceiros externos. |
| Q2 | Todo o conteúdo exige login. |
| Q3 | Migração total, sem redirecionar os links antigos do GitHub Pages. |
| Q4 | Pessoas não técnicas continuam enviando arquivos pelo Git. |
| Q5 | Repositório privado e GitHub Pages desligado. |
| Q6 | Custo zero. |
| Q7 | Uma conta do GitHub por pessoa e 2FA obrigatório na organização. |
| Q9 | Os links antigos no ClickUp não serão atualizados. |
| Q10 | Hospedagem no Cloudflare Pages com Cloudflare Access (código de uso único por e-mail, grátis até 50 usuários). |
| Q12 | Se a verificação bloquear, nada é publicado. |
| Q13 | Entram sem cadastro os e-mails de `faculdadephorte.edu.br`, `phorte.org.br`, `posphorte.com.br` e `posuscs.com.br`. |
| Q14 | Só o Marcelo cadastra e-mails externos, no painel do Cloudflare, com validade de 90 dias. |
| Q16 | A publicação roda no GitHub Actions com uma chave do Cloudflare restrita a "Pages: editar", guardada como segredo do repositório. |
| Q17 | Virada: Cloudflare no ar, teste com o Marcelo e mais 2 pessoas (uma externa); no mesmo dia, repositório privado, Pages desligado e aviso à equipe. |
| Q18 | Prévias por branch ficam para depois. |
| Q53 | A conta do Cloudflare é da Phorte, num e-mail institucional compartilhado, com 2FA e um segundo membro de reserva. Antes, confirmar com a TI se já existe uma conta. |

### Verificação

| # | Decisão |
| --- | --- |
| Q8 | O `revisar-seguranca.ps1` do agente do ClickUp é sincronizado com estas regras. A fonte é a cópia do lp-phorte. |
| Q11 | Repositório único. As pessoas com acesso são de confiança; a verificação é uma segunda linha e pode não estar sempre atualizada. |
| Q15 | Domínio desconhecido gera AVISO. BLOQUEIA só: segredos, CPF, arquivo acima de 50 MB, executáveis, SVG com script, `eval` e porta dos fundos em PHP. |
| Q23 | Imagens raster em WebP (ffmpeg), até 200 KB por arquivo. Exceções: `favicon*`, `apple-touch-icon*`, `og-image*`. SVG é permitido. |
| Q24 | Imagem fora da regra gera AVISO na publicação e BLOQUEIA na conferência do agente antes de entregar (`-Rigoroso`). |
| Q42 | Arquivo com nome de logo fora de `_marca/` gera AVISO. |
| Q49 | Fonte diferente de Poppins ou cor fora do design system, numa pasta sem `IDENTIDADE.md`, gera AVISO na publicação e BLOQUEIA no modo `-Rigoroso`. |

### Conteúdo do repositório

| # | Decisão |
| --- | --- |
| Q19 | A chave do Google citada na revisão de segurança não precisa ser revogada. |
| Q20 | Os 2 formulários do RD Station de produção viram formulários de demonstração. |
| Q21 | GIFs, anexos do ClickUp, exportação do Drive, `canva-exports` e `versao-antiga.zip` vão para `C:\acervo` e saem da árvore. O histórico não é reescrito. |
| Q22 | Depois da migração, o agente do ClickUp pode enviar branch e abrir PR no lp-phorte. |
| Q25 | Conversão única das imagens fora da regra (cerca de 209), atualizando as referências, em PRs por campanha. |
| Q33 | O agente usa uma chave fine-grained do GitHub, só para o lp-phorte, com permissão de conteúdo e PR, validade de 90 dias, guardada no Bitwarden. |

### Skills, marca e design system

| # | Decisão |
| --- | --- |
| Q26, Q27 | As skills de criação de LPs da Phorte e da USCS ficam no lp-phorte, divididas em `lp-criar`, `lp-marca` e `lp-entregar`, com arquivos de referência. Podem ser divididas de novo se crescerem. |
| Q28 | As 13 skills existentes ficam. A skill nova aponta para as genéricas; as fusões com as 5 específicas da Phorte são propostas uma a uma no PR. |
| Q29 | Cada LP tem um `HISTORICO.md`. O relatório de entrega vai como comentário na tarefa do ClickUp. Os logs da verificação ficam no resumo do GitHub Actions. |
| Q30 | Nenhum ID, token ou embed de produção do RD Station no repositório. O embed real é colocado no WordPress por uma pessoa. |
| Q31, Q39 | `_marca/` reúne os 23 logos oficiais do design system, um `LOGOS.md` gerado de `dados.ts` e a pasta `uscs/`. |
| Q34 | O `kit-html/` do design system é copiado para `_design-system/` por script. O agente lê o `DESIGN.md` primeiro. |
| Q38 | O logo branco trocado no `kit-html` é corrigido no repositório do design system. |
| Q41 | O padrão é o branding Phorte. O agente pode criar identidade de campanha quando necessário, de preferência a partir de referências. |
| Q43 | Toda LP nova tem: logo oficial sem alteração, selo e-MEC, contraste AA, alvos de toque de 44 px, formulário de demonstração com LGPD e imagens WebP. As LPs publicadas recebem o selo quando forem alteradas. |
| Q44 | Campanha especial tem `IDENTIDADE.md` com fontes, cores, motivo e origem (link da arte e quem aprovou). Sem esse arquivo, vale o padrão. |
| Q46, Q48 | A fonte principal é Poppins e as cores são as da empresa. Só campanhas especiais trocam fontes e cores. |
| Q47 | As LPs customizadas feitas no WordPress são copiadas como referência em `Pos/<slug>/`, só por leitura. São exemplos de campanha especial. |
| Q50 | Os valores das cores ficam só no design system. A skill aponta para lá. |
| Q51 | Logos institucionais (Faculdade, Pós, Phorte Educacional, USCS, parceiros) nunca são criados nem alterados. |
| Q52 | Identidade criada pelo agente fica registrada no `IDENTIDADE.md` ("origem: criada pelo agente") e é aprovada por uma pessoa antes de publicar. Não pode tirar o contraste AA nem o selo e-MEC. |

## Fases

**Fase 1 — lp-phorte** (commits locais, sem push): este registro; verificador com as severidades novas e o modo
`-Rigoroso`; publicação no Cloudflare Pages; remoção do CODEOWNERS e do ruleset; `_marca/` e `_design-system/` na
vitrine; as 3 skills; modelos de `HISTORICO.md` e `IDENTIDADE.md`; cópias de referência das LPs do WordPress;
formulários de demonstração; limpeza das referências antigas e dos arquivos pesados.

**Fase 2 — outros repositórios** (commits locais, sem push): logo branco no design system (Q38) e
`revisar-seguranca.ps1` no agente do ClickUp (Q8).

**Fase 3 — Marcelo**: conta do Cloudflare, projeto do Pages, Access, segredos do repositório, 2FA na organização,
chave do agente, push com OK explícito e a virada (Q17). Passo a passo em `docs/seguranca/README.md`.

## Ordem de envio e merge

As mudanças estão em quatro repositórios. Nada depende de ir junto, mas esta ordem evita retrabalho:

1. **Pos-Phorte-Design-System**, branch `fix/kit-html-logo-branco`: versiona o `kit-html/` com o logo branco certo.
   Antes do `git pull` da `main` no PC de trabalho, a pasta `kit-html/` solta (não rastreada) precisa sair dali, senão
   o Git recusa o pull. Ela é igual ao commit, exceto pelo logo errado, e tem cópia em `wip/pc-trabalho-2026-11-23`.
2. **clickup-webdesign-agent**, branch `chore/verificador-lp-phorte`: verificador sincronizado.
3. **lp-phorte**, branch `chore/verificador-seguranca`. Depois do merge do item 1, `scripts/sincronizar-design-system.ps1`
   (sem `-Ref`) deve terminar sem diferença: `_design-system/ORIGEM.txt` registra a versão pelo hash do conteúdo, que
   não muda quando a branch entra na `main`.
4. **second-brain-phorte**, branch `lp-phorte/plano-migracao`: cartões no quadro e nota no projeto.

Depois do merge do lp-phorte, a virada segue a Fase 3.

**Fase 4 — depois da virada**: conversão das imagens (Q25) e prévias por branch (Q18).
