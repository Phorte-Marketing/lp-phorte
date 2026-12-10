---
name: lp-criar
description: Cria ou altera landing pages e protótipos HTML da Phorte e da USCS neste repositório. Use ao montar uma LP nova, uma versão nova de LP existente ou o pacote de widget HTML para o Elementor.
---

# Criar LP Phorte e USCS

Uma LP aqui é HTML estático (sem build, sem backend) que vira protótipo na vitrine e, depois, widget HTML no
Elementor. Esta skill cobre a montagem. Identidade visual: [`lp-marca`](../lp-marca/SKILL.md). Entrega (imagens,
verificação, PR, relatório): [`lp-entregar`](../lp-entregar/SKILL.md).

## Passos

1. **Pedido.** Leia a tarefa no ClickUp ([`clickup-webdesign-workflow`](../clickup-webdesign-workflow/SKILL.md)) e o
   perfil de quem pediu ([`leticia-assistente-web`](../leticia-assistente-web/SKILL.md) ou
   [`marcelo-web-conversion-profile`](../marcelo-web-conversion-profile/SKILL.md)). Pronto quando você sabe:
   instituição (Phorte ou USCS), curso ou campanha, público, oferta, CTA e se é campanha especial.
2. **Pasta.** `<Categoria>/<slug>/`, com `Categoria` em `Graduacao`, `Pos`, `Cursos-Livres` ou `USCS`. Versão nova de
   uma LP existente vai em subpasta (`v2-<o-que-muda>/`), sem apagar a anterior. Material de trabalho (briefing,
   anexos, exportações) fica fora do repositório, no acervo.
3. **Identidade.** Siga [`lp-marca`](../lp-marca/SKILL.md). Pronto quando a pasta tem as fontes, cores e logos
   decididos e, se for campanha especial, o `IDENTIDADE.md`.
4. **Design system.** Leia `_design-system/DESIGN.md` (tokens, tipografia, componentes, contraste). Abra
   `_design-system/phorte-design-system.html` só quando faltar o detalhe de um componente.
5. **Montagem.** Escreva a página mobile first. Cada item da lista abaixo precisa estar presente.
6. **Conferência visual.** Abra a página no navegador em 375 px e em 1440 px. Pronto quando nada quebra, nenhum texto
   estoura e todos os itens obrigatórios aparecem nas duas larguras.
7. Siga para [`lp-entregar`](../lp-entregar/SKILL.md).

## Obrigatórios em toda LP

- Logo oficial de `_marca/`, sem alteração (escolha pelo guia `_marca/LOGOS.md`).
- Selo e-MEC no rodapé, com link para a consulta oficial: na Phorte, `_marca/emec-selo.svg`; na USCS, o que o
  Marketing da USCS indicar.
- Contraste AA (4,5:1 no texto, 3:1 em texto grande e ícones) e alvos de toque de pelo menos 44 px.
- Formulário de demonstração com consentimento LGPD: [`references/formularios.md`](references/formularios.md).
- Imagens raster em WebP, até 200 KB cada; SVG para ícones e logos.
- `lang="pt-BR"`, um `h1`, títulos em ordem, `alt` em toda imagem que informa, foco visível.

## Pacote para o Elementor

Quando a LP vai para um widget HTML, todo o CSS e o JS ficam isolados sob um id raiz (`#lp-<slug>`): nenhum seletor
global (`body`, `h1`, `.container`) e nenhuma variável fora do id. Fontes e imagens apontam para URL absoluta que vai
existir em produção (mídia do WordPress), nunca para a vitrine, que exige login.

## Exemplos

As campanhas especiais publicadas pela equipe estão copiadas em `Pos/<slug>/`, cada uma com `IDENTIDADE.md`. O
índice está em [`references/exemplos.md`](references/exemplos.md). Use como referência de estrutura e de nível de
acabamento, não como modelo para copiar.
