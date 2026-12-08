# Segurança do repositório e da publicação

Este repositório é público, e várias pessoas, inclusive não técnicas, colocam protótipos nele. Parte do código daqui
vai para o WordPress de produção (pacotes `elementor/`, `implementacao/` e PHP). Por isso nada entra na `main` nem vai
ao ar sem passar por três barreiras:

1. **Verificação automática em todo pull request** (`.github/workflows/verificar.yml`). Ela examina só o que o PR muda.
2. **Revisão humana obrigatória** para quem não é administrador, e do responsável técnico (`.github/CODEOWNERS`)
   sempre que o PR mexe em CI, scripts, skills de agente, PHP ou pacotes que vão para produção.
3. **Publicação controlada** (`.github/workflows/publicar.yml`). Vai ao ar só a pasta de vitrine montada por
   `scripts/montar-vitrine.ps1`, e só depois de o verificador aprovar essa pasta.

## Como publicar um protótipo (para quem não é técnico)

1. Não envie arquivos direto para a `main`. No GitHub, ao enviar arquivos ("Add file → Upload files"), escolha
   **"Create a new branch… and start a pull request"**. Ou entregue o material pelo card do ClickUp e o agente ou a
   pessoa técnica faz o PR.
2. Espere o check **verificar** ficar verde no PR. Se ficar vermelho, abra **Details**. O relatório diz o arquivo, a
   linha e o motivo, sem mostrar o valor encontrado. Corrija e envie de novo no mesmo PR.
3. O responsável técnico aprova e faz o merge. Em poucos minutos a página está na vitrine.

Não coloque no repositório briefing, anexos do ClickUp, exportações do Drive ou do Canva, planilhas, PDFs grandes,
dados de alunos ou leads, nem senhas ou chaves. Esse material fica no Drive restrito ou no acervo.

## O que a verificação bloqueia

| Regra | Por quê |
| --- | --- |
| Chaves, tokens, senhas, webhooks, chave privada, JWT, token na URL, chave do RD Station | Credencial exposta |
| CPF válido | Dado pessoal |
| Arquivo acima de 50 MB, nome de arquivo sensível (`.env`, `.pem`, `wp-config`, `.sql`…) | Regra do repositório e vazamento |
| `SCRIPT-EXTERNO`: `<script src>` de domínio fora de `scripts/dominios-permitidos.txt` | Script de terceiro roda com acesso total à página (e ao WordPress, se o pacote for colado lá) |
| `FORM-EXTERNO` e `ENVIO-DADOS`: formulário, `fetch`, `sendBeacon` ou XHR para domínio fora da lista | Captura de dados (phishing) com a marca Phorte |
| `JS-PERIGOSO`: `eval`, `new Function`, `document.write(unescape(…))`, mineradores | Execução de código escondido |
| `SVG-ATIVO`: SVG com `<script>`, `on…=` ou `javascript:` | Imagem que executa código |
| `PHP-PERIGOSO`: execução de comando, `eval`, `base64_decode`, criação de usuário ou administrador, include remoto | Funções típicas de porta dos fundos no WordPress |
| `EXECUTAVEL` (`.exe`, `.bat`, `.vbs`, `.jar`…) e `LINK-SIMBOLICO` | Não têm lugar num site estático |

**Avisos** (não bloqueiam, mas aparecem no PR): iframe ou redirecionamento para domínio fora da lista, código
decodificado em tempo de execução (`atob`), rastreamento de produção (GTM/GA/Meta/Clarity) em protótipo, formulário
RD Station real, e-mail de pessoa, arquivo compactado, script fora de `scripts/`, material interno e mudança em área
sensível.

Para liberar um domínio novo, edite `scripts/dominios-permitidos.txt` num PR. A mudança passa pelo CODEOWNERS.

O CI usa sempre o verificador e a lista de domínios **da main**, não os do PR. Um PR não consegue afrouxar a própria
verificação.

## Rodar localmente

```powershell
# antes de commitar: só o que mudou
powershell -ExecutionPolicy Bypass -File .\scripts\check-sensitive-data.ps1 -ApenasAlteracoes

# o que um PR traria em relação à main
powershell -ExecutionPolicy Bypass -File .\scripts\check-sensitive-data.ps1 -Base origin/main

# montar a vitrine e verificar exatamente o que iria ao ar
powershell -ExecutionPolicy Bypass -File .\scripts\montar-vitrine.ps1
powershell -ExecutionPolicy Bypass -File .\scripts\check-sensitive-data.ps1 -Caminho $env:TEMP\lp-phorte-vitrine -SemGit
```

## O que vai para a vitrine

Só as pastas `Graduacao`, `Pos`, `Cursos-Livres`, `USCS`, `politicas`, `faq` e o `index.html` da raiz, e só extensões
de site (HTML, CSS, JS, JSON, imagens, fontes, PDF, vídeo). Ficam fora as pastas `copy`, `referencias`, `elementor`,
`implementacao`, `docs`, `scripts`, `_tools`, `tests`, `wordpress`, `output` e `rascunhos`, as exportações do
ClickUp, do Drive e do Canva, os arquivos Markdown, PHP e compactados, e os arquivos acima de 25 MB. Toda página
ganha `<meta name="robots" content="noindex, nofollow">` e a vitrine tem `robots.txt` bloqueando buscadores.

A vitrine continua **pública para quem tem o link**. Para exigir login, publique a mesma pasta atrás de um controle
de acesso (Cloudflare Access, por exemplo). O script de montagem serve para qualquer hospedagem.

## Configurações do GitHub (administrador, uma vez, nesta ordem)

Repositório público no plano gratuito: todas as configurações abaixo estão disponíveis.

1. **Fonte do Pages**: Settings → Pages → Source = **GitHub Actions**. A partir daí o GitHub para de publicar a `main`
   inteira e só o workflow publica a vitrine.
   ```bash
   gh api -X PUT repos/Phorte-Marketing/lp-phorte/pages -f build_type=workflow
   ```
2. **Merge do PR** que traz estes arquivos. O workflow de publicação roda e a vitrine vai ao ar.
3. **Regra da main** (ruleset): exige PR, check `verificar` verde, 1 aprovação, aprovação do CODEOWNERS e aprovação
   depois do último push. Bloqueia push direto, force-push e apagar a `main`. O administrador pode fazer o merge de
   PR sem esperar aprovação, mas também não consegue dar push direto.
   ```bash
   gh api -X POST repos/Phorte-Marketing/lp-phorte/rulesets --input docs/seguranca/ruleset-main.json
   ```
   O check `verificar` só pode ser exigido depois de ter rodado uma vez (no PR do passo 2).
4. **Proteção contra push de segredos**: Settings → Code security → Secret scanning → **Push protection** = ligado.
5. **Ações permitidas**: Settings → Actions → General → "Allow GitHub-owned actions" (ou selecionadas) e "Require
   actions to be pinned to a full-length commit SHA". As permissões padrão do token já estão em leitura.
6. **Organização**: exigir 2FA de todos os membros e impedir que membros criem repositórios públicos. Contas
   compartilhadas (`MarketingPhorte`) são o ponto mais frágil: prefira uma conta pessoal por pessoa, com 2FA, e
   papel **write** (para abrir branch e PR) ou **triage**.
