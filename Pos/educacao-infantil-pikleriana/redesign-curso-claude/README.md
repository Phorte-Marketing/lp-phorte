# Redesign · Pós em Educação Infantil numa Perspectiva Pikleriana

Prévia estática de redesign baseada na solicitação do ClickUp e na copy compartilhada pela equipe. Abra `index.html` para visualizar.

Solicitação: [Redesign da página Educação Infantil numa Perspectiva Pikleriana](https://app.clickup.com/t/17tjca23vgv).

Referências: [página de Psicomotricidade indicada como direção visual](https://posphorte.com.br/pos-graduacao/educacao-psicomotora/) e [página institucional da formação Pikleriana](https://posphorte.com.br/pos-graduacao/educacao-infantil-numa-perspectiva-pikleriana/).

## Direção e conteúdo

- Identidade aproximada do site Pós Phorte: Poppins, fundo quente, texto carvão e acentos terracota com CTA vermelho.
- Usa a marca oficial e fotos de docentes disponíveis no repositório.
- Copy, dados principais e oito módulos conferidos na página institucional do curso.
- Formulário demonstrativo: não envia, armazena nem coleta dados.

## Pontos para a etapa de produção

- Atualizar turma, calendário e condições comerciais conforme a oferta vigente.
- Validar a lista final de docentes e os links de conteúdo com a equipe do curso.
- Configurar o formulário e o destino do CTA no ambiente de produção.

Não publicar, enviar ou integrar esta prévia à produção.

## Revisão da copy completa (30/11/2026)

- Página reconstruída sobre o sistema visual da referência de Psicomotricidade (`referencia.html`): hero, informações rápidas, conceito, apresentação em vídeo, na prática, metodologia, programa (acordeão), avaliação, público, docentes, depoimentos e investimento, com CTA fixo.
- 100% da copy `REESTRUTURAÇÃO DE LP I EDUCAÇÃO INFANTIL NUMA PERSPECTIVA PIKLERIANA I COPY COMPLETA.md` está na página (conferência automática frase a frase). Correções: "Pikker" → "Pikler", "Módulo l" → "Módulo I", "Garantir minha vagaq" → "Garantir minha vaga".
- Os 8 vídeos da copy são públicos e carregam sob clique (youtube-nocookie). O link do YouTube Studio foi convertido para o vídeo público `P8EVGJF1xAE`.
- Fotos dos docentes vieram do site institucional (mapeadas pelos nomes da página atual) e agora ficam locais em `../assets/site/`. Denise Beraldo Valente usa a foto enviada pela equipe (`../assets/docente-denise-beraldo-valente.webp`).
- CTA "Garantir minha vaga" aponta para o pré-cadastro atual do curso (4740).
- Pendente: complemento da biografia de Bete Godoy (a frase termina em "É coordenadora e professora da", sinalizada na página).

## Fotos dos docentes (01/12/2026)

- Bete Godoy e Cíntia Manieri Marciano usam as fotos enviadas pela equipe no Drive (`../assets/docente-*.webp`, recortadas em 4:5 no mesmo enquadramento das demais).
- A copy atualizada no Google Docs é igual à versão já aplicada; a biografia de Bete Godoy continua terminando em "É coordenadora e professora da".
- A pasta também tem uma foto de "Jonathan Muller", que não está na lista de docentes da copy: não foi incluída.

## Revisão de responsividade (30/11/2026)

Conferida com medição automática em 360, 390 e 768px: sem rolagem horizontal e com textos de no mínimo 12px.
- Celular: títulos longos da copy ficam mais compactos, o topo mostra a copy e o CTA antes da imagem, e o botão "Garantir minha vaga" ocupa a largura toda.
- Docentes viram lista compacta (foto + nome) no celular e grade de 3 colunas no tablet.
- Depoimentos viram carrossel horizontal com snap até 900px, com a dica "Deslize para ver mais".
- O CTA fixo respeita a área segura do iPhone, some na seção de investimento (evita CTA duplicado) e não cobre o fim da página.
- Hover desativado em telas de toque. Em telas de até 400px, os cartões de avaliação mostram o ícone acima do texto.

## Imagens do Drive da equipe (01/12/2026)

- Conceito: a foto histórica de Emmi Pikler com um bebê (`../assets/pikler-emmi-bebe.webp`, de "Módulo III.png") substitui a ilustração genérica de crianças.
- Metodologia: a foto do encontro presencial (`../assets/pikler-encontro-presencial.webp`, de "Módulo I (2).png") acompanha o bloco "Como funciona a Pós".
- Docentes: Denise Beraldo Valente ganhou a foto enviada pela equipe (antes aparecia com as iniciais "DV").

## Imagens em WebP (01/12/2026)

- Todas as imagens da página são WebP locais com até 200 KB: fotos do site em `../assets/site/`, capas dos vídeos do YouTube em `../assets/yt/` e as demais em `../assets/`. A página não carrega mais imagens de posphorte.com.br nem de i.ytimg.com.

## Ajustes do card (01/12/2026, comentários da Brenda)

- Datas: hero, selo, investimento e CTA fixo passam a usar "Inscrições abertas para a turma 2027/01" e "Início das aulas em 13/03/2027". Saíram "Turma confirmada", "últimas 10 vagas" e "início imediato".
- Fotos mais recentes (recorte 4:5, WebP): Cristiano Alcântara (mesma foto da Pós em Registro, do Drive DOCENTES), Maria Helena Pelizon, Luanna Nascimento e Valéria Pasetchny (fotos usadas nas LPs de 2026).
- O hero continua com a foto do bebê que já está no site desde 2022 (foto de banco, não gerada por IA). As imagens geradas por IA já tinham sido trocadas pelas fotos enviadas pelas coordenadoras.

## Comentários da Brenda no card (01/12/2026, tarde)

- Fotos dos docentes trocadas pelas da pasta DOCENTES do Drive (as "da direita" nos comparativos do card): Tânia Fukelmann Landau, Suzana Macedo Soares, Patrícia Bignardi Torres, Paula Nabinger, Mariana Queiroz Americano e Luanna Nascimento. Valéria e Maria Helena já estavam com as fotos certas.
- Correção: a foto usada antes para Luanna (`assets/luanna.webp`) é na verdade da Paula Nabinger.
- Hero: o bebê de banco de imagens foi trocado pela foto original da criança com as caixas de madeira (Drive, "6.HEIC", 5712x4284), recortada e comprimida (`../assets/pikler-crianca-caixa.webp`). O cubo de madeira à direita foi removido no Magnific (retoque com máscara só sobre o móvel; criança, caixa e mão intactas). A versão "ChatGPT Image" do mesmo Drive não foi usada.
- "Para quem é": mesmo formato da Pós em Registro (foto com áreas em etiquetas), com a foto do módulo IV do site.
- "Por dentro do curso": título acima, vídeo e foto lado a lado com a mesma altura. Centralizado a pedido do Marcelo (a Brenda sugeriu alinhado à esquerda).

## Depoimentos (01/12/2026)

- Três depoimentos curtos novos do card (Carla Fernanda, Gisele e Jaqueline) entram ao lado dos de Adrielly e Silmara. No desktop ficam os 5 em linha e o cartão "Garantir minha vaga" abaixo; no celular e tablet, carrossel.
