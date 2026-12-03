# Videocirurgia e Biópsias Laparoscópicas

Protótipo estático para revisão (curso de extensão, Medicina Veterinária, 2 módulos online + 1 treinamento hands-on presencial). Mesma estrutura da página aprovada de Videocirurgia Urinária, na identidade de veterinária (verde).

- `v1-veterinaria-verde/`: pasta com `index.html` + `assets/`, otimizada para celular (HTML pré-renderizado, CSS e fontes enxutos, imagens responsivas, carregamento sob demanda). A imagem do topo é gerada por IA e provisória.
- `v1-veterinaria-verde-preco/`: a mesma página com valor no topo e no fim (cartão do hero, Investimento, chamada final, barra do celular e FAQ) e botão "Quero me inscrever". **O valor (R$ 2.490,00 ou 12x de R$ 207,50) é ilustrativo**, não vem do briefing, e está marcado na tela como "Valor ilustrativo da prévia".
- `v2-veterinaria-verde-preco-link/`: versão com preço **sem formulário**: todos os botões "Quero me inscrever" abrem um link externo de inscrição em nova aba. **O valor é ilustrativo e o link é provisório** (catálogo de cursos da Phorte); ambos estão marcados na tela. Trocar `LINK_INSCRICAO` e `PRECO` no código-fonte quando forem definidos.

Navbar e rodapé estão fora do escopo. O corpo docente é um carrossel (rolagem por toque no celular, setas e teclado no desktop).

Para abrir localmente, use um servidor HTTP (`npx serve v1-veterinaria-verde`); com duplo clique (`file://`) o navegador bloqueia o JavaScript.

## Pendências (marcadas nas páginas)

- Dias do módulo presencial: o briefing diz "5 e 16 de maio de 2027" (provável erro de digitação; 15 e 16/5 são sábado e domingo).
- Valor e parcelas, política de cancelamento, pré-requisitos, local/vagas do módulo presencial, certificado, módulo 2 ao vivo ou gravado, titulação dos docentes, telefone de contato (o rodapé ainda mostra um número de exemplo), destino do formulário (o envio não está ligado a nenhum sistema) e texto de privacidade (LGPD).
- Foto de Fernando Wiecheteck de Souza (não está na pasta do Drive); foto de Gabriela Melo com marca d'água; foto de Roberto Thiesen em baixa resolução.
- Link do módulo 1 (campo em branco no briefing).
