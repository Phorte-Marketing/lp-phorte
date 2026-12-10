---
name: lp-marca
description: Regras de logo, fonte e cor das LPs da Phorte e da USCS, inclusive campanha especial com identidade própria. Use sempre que uma LP escolher ou mudar logo, fonte, cor, ilustração ou selo, ou quando uma tarefa falar em campanha especial.
---

# Marca nas LPs

## Padrão

Toda LP usa o **branding Phorte**: fonte Poppins e as cores do design system. Os valores ficam só em
`_design-system/DESIGN.md`; leia de lá, nunca de outra LP. Se uma cor que você precisa não existe nos tokens, use o
token mais próximo e registre a falta no relatório de entrega.

## Logos

Use o **arquivo oficial**: Faculdade Phorte, Pós Phorte, Phorte Educacional, parceiros e programas em `_marca/`
(guia de uso em `_marca/LOGOS.md`); USCS em `_marca/uscs/`. O logo entra como está, com a versão branca só sobre
fundo escuro. Se a versão certa não existe, pare e peça ao Marketing. Redesenhar, recolorir, distorcer, recortar,
vetorizar ou "atualizar" um logo institucional nunca é opção, nem em campanha especial.

## Campanha especial

Só uma pessoa marca uma LP como campanha especial (na tarefa ou no pedido). Nesse caso a LP pode ter fontes, cores,
ilustrações e uma marca de evento próprias, e a pasta ganha um `IDENTIDADE.md` (modelo em
[`modelos/IDENTIDADE.md`](modelos/IDENTIDADE.md)). Sem esse arquivo o verificador trata a LP como padrão e, na
conferência do agente, bloqueia fonte e cor fora do design system.

De onde vem a identidade, em ordem:

1. **Arte da campanha** que veio com a tarefa (Canva, peça de mídia, key visual): reproduza fontes e cores dela.
2. **Referências** indicadas pela equipe: as LPs em `Pos/<slug>/` com `IDENTIDADE.md` e o que vier na tarefa.
3. **Criada pelo agente**, quando não houver arte nem referência suficiente: proponha uma identidade coerente com
   o tema e registre `Origem: criada pelo agente`, com as referências usadas. O relatório de entrega pede aprovação
   de uma pessoa antes de publicar.

Em qualquer origem, continuam valendo: logos oficiais sem alteração, selo e-MEC, contraste AA e alvos de 44 px.
