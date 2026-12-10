---
name: lp-entregar
description: Entrega uma LP ou protótipo deste repositório: imagens, verificação rigorosa, histórico, commit, PR e relatório no ClickUp. Use quando a LP estiver pronta para revisão ou publicação, ou quando pedirem commit, PR, revisão de segurança ou relatório de entrega.
---

# Entregar LP

A entrega termina com um PR aberto, o check `verificar` verde e o relatório na tarefa do ClickUp. Quem faz o merge é
uma pessoa; depois do merge, a vitrine publica sozinha em `https://lp-phorte.pages.dev/<caminho da pasta>/`.

## Passos

1. **Imagens.** Converta toda imagem raster para WebP até 200 KB: [`references/imagens.md`](references/imagens.md).
   Atualize as referências no HTML e no CSS. Pronto quando nenhum PNG, JPG ou GIF da pasta é usado pela página.
2. **Verificação rigorosa.** Rode na pasta da LP:
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\scripts\check-sensitive-data.ps1 -Caminho .\<Categoria>\<slug> -SemGit -Rigoroso
   ```
   O modo rigoroso também exige o selo e-MEC (`SEM-EMEC`). Pronto quando a saída diz "Sem bloqueios". Cada aviso
   restante entra no relatório com o motivo de ficar.
3. **Histórico.** Acrescente uma linha ao `HISTORICO.md` da pasta (crie a partir de
   [`modelos/HISTORICO.md`](modelos/HISTORICO.md) se não existir): data, link da tarefa, o que mudou, quem pediu.
4. **Índice.** Registre ou atualize o projeto no `index.html` da raiz: categoria, prioridade e estado (`Solicitado`,
   `Em andamento`, `Concluído`, `Pausado` ou `Cancelado`). Projetos em acompanhamento vêm antes dos concluídos.
5. **Commit e PR.**
   - Branch `lp/<slug>` a partir da `main` atualizada. Nunca commit nem push na `main`, nunca force-push, nunca merge.
   - `git add` só da pasta da LP, do `index.html` e do que a tarefa pediu; revise `git diff --cached --stat` e rode
     `git diff --cached --check`.
   - Mensagem `tipo: descrição` em português (`feat: LP de Biomecânica v2`).
   - Push e PR usam a chave do agente da variável de ambiente; ela nunca aparece em arquivo, comando registrado ou
     relatório. Corpo do PR: o que é, link da tarefa, pendências de aprovação, avisos.
   - Pronto quando o check `verificar` do PR está verde. Se ficar vermelho, corrija na mesma branch.
6. **Relatório.** Comente na tarefa do ClickUp com o modelo de [`references/relatorio.md`](references/relatorio.md).

## Regras

- Trabalho de outra pessoa na mesma pasta ou no mesmo worktree fica intocado: commit só do que é seu.
- Segredo, dado pessoal ou arquivo sensível encontrado: pare, não faça commit e avise na tarefa sem copiar o valor.
- Identidade com `Origem: criada pelo agente` e aprovação pendente: o PR e o relatório pedem a aprovação de forma
  explícita, e o merge espera por ela.
