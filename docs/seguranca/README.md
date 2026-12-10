# Segurança do repositório e da publicação

Este repositório é privado. Várias pessoas, inclusive não técnicas e agentes, colocam protótipos nele, e parte do
código vai para o WordPress de produção (pacotes `elementor/`, `implementacao/` e PHP). As decisões que levaram a
este desenho estão em [`PLANO-MIGRACAO.md`](./PLANO-MIGRACAO.md).

Três barreiras:

1. **Verificação automática em todo pull request** (`.github/workflows/verificar.yml`). Examina só o que o PR muda,
   com o verificador e as listas **da main**: um PR não consegue afrouxar a própria verificação.
2. **Publicação verificada** (`.github/workflows/publicar.yml`). Vai ao ar só a pasta de vitrine montada por
   `scripts/montar-vitrine.ps1`, e só se o verificador não encontrar bloqueio nessa pasta. Com bloqueio, nada é
   publicado. Essa barreira vale também para push direto na `main`, que o plano gratuito não consegue impedir.
3. **Login para ver** (Cloudflare Access). A vitrine fica em `lp-phorte.pages.dev` e só abre para quem recebe o
   código de acesso no e-mail.

As pessoas com acesso ao repositório são de confiança. A verificação é uma segunda linha e pode não pegar tudo.

## Como publicar um protótipo (para quem não é técnico)

1. No GitHub, ao enviar arquivos ("Add file → Upload files"), escolha **"Create a new branch… and start a pull
   request"**. Ou entregue o material pelo card do ClickUp, e o agente ou a pessoa técnica faz o PR.
2. Espere o check **verificar** ficar verde no PR. Se ficar vermelho, abra **Details**: o relatório diz o arquivo, a
   linha e o motivo, sem mostrar o valor encontrado. Corrija e envie de novo no mesmo PR. Avisos amarelos não
   impedem, mas leia.
3. Quem é técnico faz o merge. Em poucos minutos a página está na vitrine.

Imagens: converta para WebP com ffmpeg, até 200 KB por arquivo (`ffmpeg -i foto.jpg -vf "scale='min(1600,iw)':-2"
-c:v libwebp -quality 78 foto.webp`). Logos: use os de `_marca/`, nunca uma cópia própria.

Não coloque no repositório briefing, anexos do ClickUp, exportações do Drive ou do Canva, planilhas, PDFs grandes,
dados de alunos ou leads, nem senhas ou chaves. Esse material fica no Drive restrito ou no acervo.

## O que a verificação bloqueia

| Regra | Por quê |
| --- | --- |
| Chaves, tokens, senhas, webhooks, chave privada, JWT, token na URL, chave do RD Station, arquivo sensível (`.env`, `.pem`, `wp-config`…) | Credencial exposta |
| CPF válido | Dado pessoal |
| Arquivo acima de 50 MB | Regra do repositório |
| `JS-PERIGOSO`: `eval`, `new Function`, `document.write(unescape(…))`, mineradores | Execução de código escondido |
| `SVG-ATIVO`: SVG com `<script>`, `on…=` ou `javascript:` | Imagem que executa código |
| `PHP-PERIGOSO`: execução de comando, `eval`, `base64_decode`, criação de usuário ou administrador, include remoto | Funções típicas de porta dos fundos no WordPress |
| `EXECUTAVEL` (`.exe`, `.bat`, `.vbs`, `.jar`…) | Não tem lugar num site estático |

**Avisos** (não bloqueiam, aparecem no PR): script, formulário, envio de dados, iframe ou redirecionamento para domínio
fora de `scripts/dominios-permitidos.txt`; código ofuscado; rastreamento de produção; formulário RD Station real;
e-mail de pessoa; arquivo compactado; script fora de `scripts/`; link simbólico; material interno; mudança em área
sensível; imagem fora da regra; fonte ou cor fora do design system sem `IDENTIDADE.md`; logo fora de `_marca/`.

**Modo `-Rigoroso`** (conferência do agente antes de entregar): imagem fora da regra e fonte ou cor fora do padrão sem
`IDENTIDADE.md` passam a bloquear, e a pasta precisa ter o selo e-MEC em alguma página (`SEM-EMEC`).

Na varredura completa (repositório inteiro e publicação da vitrine), os avisos de padrão visual (imagem, fonte, cor,
logo) aparecem numa tabela por pasta, para não esconder os outros avisos; `-Detalhado` lista um por um.

Para liberar um domínio, edite `scripts/dominios-permitidos.txt` num PR. As cores do padrão vêm de
`scripts/paleta-design-system.txt`, gerada por `scripts/sincronizar-design-system.ps1`: não edite à mão.

## Rodar localmente

```powershell
# antes de commitar: só o que mudou
powershell -ExecutionPolicy Bypass -File .\scripts\check-sensitive-data.ps1 -ApenasAlteracoes

# o que um PR traria em relação à main
powershell -ExecutionPolicy Bypass -File .\scripts\check-sensitive-data.ps1 -Base origin/main

# conferência do agente numa LP
powershell -ExecutionPolicy Bypass -File .\scripts\check-sensitive-data.ps1 -Caminho .\Pos\minha-lp -SemGit -Rigoroso

# montar a vitrine e verificar exatamente o que iria ao ar
powershell -ExecutionPolicy Bypass -File .\scripts\montar-vitrine.ps1
powershell -ExecutionPolicy Bypass -File .\scripts\check-sensitive-data.ps1 -Caminho $env:TEMP\lp-phorte-vitrine -SemGit

# atualizar _design-system/, _marca/ e a paleta a partir do design system
powershell -ExecutionPolicy Bypass -File .\scripts\sincronizar-design-system.ps1
```

## O que vai para a vitrine

Só as pastas `Graduacao`, `Pos`, `Cursos-Livres`, `USCS`, `politicas`, `faq`, `_marca`, `_design-system` e o
`index.html` da raiz, e só extensões de site (HTML, CSS, JS, JSON, imagens, fontes, PDF, vídeo) mais os
`IDENTIDADE.md`. Ficam fora as pastas `copy`, `referencias`, `elementor`, `implementacao`, `docs`, `scripts`,
`_tools`, `tests`, `wordpress`, `output` e `rascunhos`, as exportações do ClickUp, do Drive e do Canva, os outros
arquivos Markdown, PHP e compactados, e os arquivos a partir de 25 MB (limite do Cloudflare Pages). Toda página ganha
`<meta name="robots" content="noindex, nofollow">`; a vitrine tem `robots.txt` e `_headers` com `X-Robots-Tag`.

## Configuração (administrador, uma vez, nesta ordem)

### 1. Conta e projeto no Cloudflare

1. Pergunte à TI se a Phorte já tem conta no Cloudflare. Se tiver, use-a. Se não, crie uma num **e-mail
   institucional compartilhado** (caixa de grupo), não num e-mail pessoal. Ative 2FA; senha e códigos de
   recuperação no Bitwarden. Convide uma segunda pessoa como administradora de reserva.
2. **Workers & Pages → Create → Pages → Upload assets (Direct Upload)**, nome **`lp-phorte`**. Não conecte ao GitHub:
   quem publica é o workflow. Para criar o projeto, suba qualquer pasta pequena (por exemplo, a vitrine montada
   localmente); o workflow substitui na primeira publicação.
3. Anote o **Account ID** (aparece na página inicial da conta).
4. **My Profile → API Tokens → Create Token → Custom token**: permissão **Account → Cloudflare Pages → Edit**, só nesta
   conta, com validade (por exemplo, 1 ano, com lembrete para renovar). Guarde no Bitwarden.

### 2. Login para ver (Cloudflare Access)

1. **Zero Trust** (escolha o plano Free, 50 usuários) → nome da equipe `phorte` → login por **One-time PIN**.
   O cadastro do Zero Trust pode pedir um cartão mesmo no plano Free; não há cobrança até 50 usuários.
2. **Access → Applications → Add → Self-hosted**: domínios `lp-phorte.pages.dev` e `*.lp-phorte.pages.dev` (este
   cobre as prévias de cada publicação). Sessão de 24 horas.
3. Política **Phorte** (Allow): *Emails ending in* `@faculdadephorte.edu.br`, `@phorte.org.br`, `@posphorte.com.br`,
   `@posuscs.com.br`.
4. Política **Externos** (Allow): *Emails* com a lista de parceiros. Só o Marcelo mexe nela. Cada e-mail entra com
   data de revisão de 90 dias: anote a data no campo de descrição e remova quem venceu.
5. Teste numa aba anônima: a página pede e-mail; um e-mail fora das regras não recebe código.

### 3. Segredos do repositório no GitHub

Settings → Secrets and variables → Actions → New repository secret:

- `CLOUDFLARE_API_TOKEN`: a chave do passo 1.4.
- `CLOUDFLARE_ACCOUNT_ID`: o Account ID.

Sem eles, o workflow de publicação monta, verifica, avisa e não publica.

### 4. GitHub

1. **Organização**: exigir 2FA de todos os membros; uma conta por pessoa (evite contas compartilhadas como
   `MarketingPhorte`); papel **write** para quem abre branch e PR.
2. **Ações permitidas**: Settings → Actions → General → "Require actions to be pinned to a full-length commit SHA".
3. **Chave do agente do ClickUp**: chave fine-grained, só para `Phorte-Marketing/lp-phorte`, permissões *Contents:
   Read and write* e *Pull requests: Read and write*, validade de 90 dias, no Bitwarden. O agente a lê de variável de
   ambiente; nunca vai para arquivo do repositório.

### 5. Virada (no mesmo dia)

1. Merge do PR que traz esta configuração. Confira no Actions que a publicação rodou e que
   `https://lp-phorte.pages.dev` pede login.
2. Teste com o Marcelo e mais 2 pessoas, uma delas externa.
3. Settings → General → **Change visibility → Private**.
4. Settings → Pages → **Unpublish** (desliga `phorte-marketing.github.io/lp-phorte`).
5. Avise a equipe: o endereço novo é `https://lp-phorte.pages.dev`, com login pelo e-mail. Os links antigos deixam de
   funcionar e não são redirecionados.

No repositório privado do plano gratuito não existem regra de branch, CODEOWNERS obrigatório nem segredos por
ambiente. Por isso a publicação verifica de novo antes de publicar.
