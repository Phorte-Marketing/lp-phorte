# Pós em Registro e Documentação Pedagógica — redesign da página do curso

Tarefa ClickUp [17tjca23vq3](https://app.clickup.com/t/9013299512/17tjca23vq3): novo design da página do curso, com a copy aprovada e a identidade visual da Pós em Psicomotricidade, Educação e Desenvolvimento Infantil.

- **Página atual:** <https://posphorte.com.br/pos-graduacao/registro-e-documentacao-pedagogica-2/>
- **Referência visual:** <https://posphorte.com.br/pos-graduacao/educacao-psicomotora/> (off-white / areia + rosa terroso + sálvia + verde-musgo, Poppins, botões pílula, formas orgânicas)
- **Copy:** [Google Doc](https://docs.google.com/document/d/1DGEcWCFRPQgw3e9-pusRVf3MiLBkWMniY9VrMS5NPeA/edit?usp=sharing), usada sem alteração de texto (só ortografia óbvia: "Documentacao", "Estetica", "constróem", "Neuropsicossociologica", "protoinfancia", "Lingua").

## Estrutura

- `index.html` + `styles.css` + `script.js`: prévia estática (cabeçalho e rodapé são só da prévia).
- `elementor/gerar.mjs` → `elementor/widget-html.html`: a página num bloco único, com o CSS isolado em `#lp-pos-registro`, para colar no widget HTML do Elementor. Rodar `node elementor/gerar.mjs` depois de qualquer mudança no `index.html`, `styles.css` ou `script.js`.
- `assets/`: imagens WebP reaproveitadas do site atual (hero, avaliação, público, fotos de Ana Lúcia, Cristiano e Maria Carmen recortadas sem a moldura rosa). O gerador aponta para `https://posphorte.com.br/wp-content/uploads/2026/10/<nome>.webp`; subir os arquivos com o mesmo nome na biblioteca de mídia (ou passar outra pasta como argumento).

## Seções e botões de conversão

Hero · informações rápidas (380h/18 meses, Ao vivo/Online, e-MEC) · proposta + vídeo · "Como essa pós impacta a sua prática?" + vídeo · formato/metodologia + vídeo + aulas online · matriz de 8 módulos (acordeão) · avaliação e cronograma · para quem é · corpo docente · depoimentos em vídeo · investimento.

Botão **Garantir minha vaga** em: cabeçalho, hero, proposta, vídeo de impacto, vídeo do currículo, matriz, público, investimento e barra fixa (desktop e mobile, aparece depois do hero e some na seção de investimento). Todos usam o link de inscrição que já existe na página atual:
`https://inscricao.posphorte.com.br//inscricao/pre-cadastro/registro-e-documentacao-pedagogica/3982/1?`

Não há formulário na página (a inscrição é a página externa, como hoje). Os vídeos do YouTube só carregam no clique (youtube-nocookie).

## Pendências de copy (placeholders no `index.html`: buscar por `PLACEHOLDER`, `[N]`, `[valor]`, `[taxa]`)

O documento aprovado traz trechos que parecem ter vindo da pós Pikleriana. Foram mantidos como estão e marcados com `REVISAR COPY` no `index.html`:

1. Formato: "adaptar os fundamentos de Emmi Pikler à realidade brasileira".
2. Depoimentos: título "Descubra a Pós-graduação em Educação Infantil numa Perspectiva Pikleriana…" (e os dois vídeos, informados como links do YouTube Studio).
3. Investimento: o bloco aparecia sob o título da Pikleriana. Valor da copy: **24x de R$ 407,00 + taxa de R$ 100,00**; a página atual mostra R$ 480,00. Na página o rótulo do curso foi trocado para "Pós-graduação em Registro e Documentação Pedagógica".
4. "Em apenas 8 módulos": a página atual lista 9 (com Fotografia e Infâncias e Documentação Pedagógica: Observação, Reflexão e Comunicação); a copy traz 8.
5. Docentes Rúbia Armelini de Freitas e Letícia Caroline Streit estão na página atual, mas não na copy (ficaram de fora). Só Ana Lúcia, Cristiano e Maria Carmen têm foto; os demais usam iniciais.
6. Não consultei a pasta do Drive; usei só as imagens que já estão no site.

## Pendências de publicação

Subir as imagens, colar o widget, conferir SEO (título e meta description estão no `index.html`) e testar o link de inscrição. Sem publicação feita.
