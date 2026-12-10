# Revisão de segurança antes do commit

Antes de adicionar ou enviar qualquer arquivo para este repositório, faça uma revisão de variáveis de ambiente e valores hardcoded.

## Checklist obrigatório

- Não incluir arquivos `.env`, `.env.*`, chaves privadas, certificados ou arquivos de configuração local.
- Não incluir senhas, tokens, API keys, webhooks, cookies ou credenciais de serviços.
- Não incluir dados pessoais reais de leads, alunos, stakeholders ou usuários.
- Conferir HTML, CSS, JavaScript, JSON, YAML, Markdown e nomes de arquivos em busca de segredos.
- Usar valores fictícios ou placeholders, como `SEU_TOKEN_AQUI`, nos protótipos.
- Se um segredo aparecer, removê-lo do arquivo e avisar a equipe; se já tiver sido enviado, revogá-lo imediatamente.

## Verificação local

Na raiz do repositório, execute:

```powershell
# antes de commitar: só o que mudou em relação ao HEAD (incluindo arquivos novos)
powershell -ExecutionPolicy Bypass -File .\scripts\check-sensitive-data.ps1 -ApenasAlteracoes

# auditoria do repositório inteiro (pode gravar o relatório em Markdown)
powershell -ExecutionPolicy Bypass -File .\scripts\check-sensitive-data.ps1 -Saida relatorio.md
```

O script examina os arquivos que o Git conhece (rastreados e novos não ignorados) e **nunca imprime o valor encontrado**: mostra só arquivo, linha, regra e uma máscara. Códigos de saída: `0` sem bloqueios, `1` há bloqueios, `2` erro de uso.

**BLOQUEIA** (corrija antes de `git add` ou `git push`): chave AWS, token do GitHub, Slack ou de modelo de IA, chave privada, webhook, JWT, credencial atribuída em texto (`api_key`, `secret`, `password`, `authorization` com valor), token na URL, chave de integração do RD Station, CPF com dígito verificador válido, nome de arquivo sensível (`.env`, `.pem`, `wp-config`, `.sql`, `.har`…) e arquivo acima de 50 MB.

**BLOQUEIA também:** `eval`/`new Function` e mineradores em JavaScript, SVG com script, PHP com função típica de porta dos fundos e executáveis.

**AVISO** (decida e registre, não bloqueia): script, formulário, envio de dados, iframe ou redirecionamento para domínio fora de `scripts/dominios-permitidos.txt`, código ofuscado, rastreamento de produção, chave do Google (só pode ficar se for de navegador, restrita por referência HTTP e a APIs específicas), embed de formulário RD Station de produção (em protótipo use o formulário de demonstração), e-mail que parece de pessoa, `.env.example`, pastas de material interno (`clickup-attachments*`, exportações do Drive e do Canva), link simbólico, imagem fora da regra (raster que não é WebP, ou WebP acima de 200 KB), fonte diferente de Poppins ou cor fora do design system numa pasta sem `IDENTIDADE.md`, e arquivo de logo fora de `_marca/`.

**Conferência do agente** (`-Rigoroso`): antes de entregar uma LP, o agente roda o verificador na pasta dela com `-Rigoroso`. Nesse modo, imagem fora da regra e fonte ou cor fora do padrão sem `IDENTIDADE.md` bloqueiam, e a pasta precisa ter o selo e-MEC em alguma página (`SEM-EMEC`).

Na varredura completa (repositório inteiro ou vitrine), os avisos de padrão visual saem resumidos numa tabela por pasta; `-Detalhado` lista um por um.

Valores placeholder (`SEU_TOKEN_AQUI`, `exemplo`, `<...>`) não são acusados. A revisão manual continua obrigatória: nenhuma ferramenta automática identifica todos os tipos de segredo.

Não faça `git add` ou `git push` enquanto a verificação apresentar bloqueios não justificados.

## CI e publicação

Todo pull request passa por esta mesma verificação no GitHub Actions. A publicação verifica de novo a pasta de vitrine e, com bloqueio, não publica nada. Regras, fluxo para quem não é técnico e configurações do GitHub: [`docs/seguranca/README.md`](./docs/seguranca/README.md).
