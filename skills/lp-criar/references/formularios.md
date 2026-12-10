# Formulários nas LPs

O repositório não guarda formulário real do RD Station: nem o script `rdstation-forms`, nem o id do formulário, nem
token. O protótipo leva um **formulário de demonstração**, e uma pessoa troca pelo embed real ao montar a página no
WordPress.

## Formulário de demonstração

```html
<!-- Formulário de demonstração: no WordPress, trocar pelo formulário RD Station "<nome do formulário no RD>". -->
<form class="form-demo" action="#" onsubmit="this.querySelector('[role=status]').textContent='Formulário de demonstração: nada foi enviado.'; return false;">
  <p><label>Nome<br><input type="text" name="nome" autocomplete="name" required></label></p>
  <p><label>E-mail<br><input type="email" name="email" autocomplete="email" required></label></p>
  <p><label>Telefone (WhatsApp)<br><input type="tel" name="telefone" autocomplete="tel" required></label></p>
  <p><label>Curso de interesse<br><input type="text" name="curso"></label></p>
  <p><label><input type="checkbox" name="lgpd" required> Concordo em receber comunicações da Faculdade Phorte,
    conforme a <a href="https://faculdadephorte.edu.br/politica-de-privacidade/">Política de Privacidade</a>.</label></p>
  <p><button type="submit">Quero saber mais</button></p>
  <p role="status" aria-live="polite"></p>
</form>
```

- Campos padrão: nome, e-mail, telefone (WhatsApp) e consentimento LGPD. Acrescente só o que a tarefa pedir.
- Na USCS, troque o nome da instituição e o link da política de privacidade pelos da USCS.
- Cada campo tem `label` visível, `autocomplete` e alvo de 44 px.
- No comentário, registre o **nome** do formulário no RD Station, se a tarefa disser qual é. O id nunca.

## Envio para outro destino

Formulário que envia dados (`action` com URL, `fetch`, `sendBeacon`) para domínio fora de
`scripts/dominios-permitidos.txt` gera aviso no verificador. Em protótipo, mantenha `action="#"`.
