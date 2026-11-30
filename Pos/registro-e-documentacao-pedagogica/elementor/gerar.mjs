// Gera elementor/widget-html.html: a LP (index.html) num único bloco para colar no widget "HTML"
// do Elementor em posphorte.com.br.
//
//   node elementor/gerar.mjs [URL da pasta de imagens]
//
// Sem argumento, as imagens vêm da biblioteca de mídia do WordPress (uploads/2026/10/), onde devem
// estar com o mesmo nome de assets/.
//
// O que faz:
// - Pega o conteúdo entre <!-- WIDGET:START/END --> e <!-- STICKY:START/END --> (cabeçalho e rodapé
//   da prévia ficam de fora: no site valem os do tema).
// - Antepõe #lp-pos-registro a cada seletor do styles.css, para o tema e o Elementor não alterarem
//   a página (e a página não alterar o resto do site).
// - Aponta assets/ para a pasta de imagens e inclui script.js como está.
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const RAIZ = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');
const SAIDA = path.join(RAIZ, 'elementor', 'widget-html.html');
const ID = '#lp-pos-registro';
const BASE = (process.argv[2] || 'https://posphorte.com.br/wp-content/uploads/2026/10/').replace(/\/?$/, '/');

const ler = (f) => fs.readFileSync(path.join(RAIZ, f), 'utf8');
const html = ler('index.html');
const css = ler('styles.css');
const script = ler('script.js');

const entre = (a, b) => {
  const i = html.indexOf(a), j = html.indexOf(b);
  if (i < 0 || j < 0) throw new Error(`marcador ausente: ${a}`);
  return html.slice(i + a.length, j).trim();
};
let corpo = entre('<!-- WIDGET:START -->', '<!-- WIDGET:END -->');
const fixo = entre('<!-- STICKY:START -->', '<!-- STICKY:END -->');

// ── CSS: separa em regras respeitando chaves e parênteses
function blocos(texto) {
  const out = [];
  let i = 0;
  while (i < texto.length) {
    const ini = i;
    let prof = 0;
    while (i < texto.length) {
      const c = texto[i];
      if (c === '{') prof++;
      else if (c === '}') { prof--; if (prof === 0) { i++; break; } }
      i++;
    }
    const b = texto.slice(ini, i).trim();
    if (b) out.push(b);
  }
  return out;
}
function prefixar(seletores) {
  return seletores.split(',').map((s) => {
    s = s.trim();
    if (!s) return s;
    if (s === ':root' || s === 'html' || s === 'body' || s === '.rdp') return ID;
    if (s === '*') return `${ID} *`;
    if (s.startsWith('.js ')) return `html.js ${ID} ${s.slice(4)}`;
    return `${ID} ${s}`;
  }).join(',');
}
function converter(texto) {
  return blocos(texto.replace(/\/\*[\s\S]*?\*\//g, '')).map((b) => {
    const abre = b.indexOf('{');
    const cab = b.slice(0, abre).trim();
    const miolo = b.slice(abre + 1, b.lastIndexOf('}'));
    if (cab.startsWith('@keyframes')) return b;
    if (cab.startsWith('@media')) return `${cab}{${converter(miolo)}}`;
    if (cab === 'html' || cab.startsWith('html{') ) return '';
    return `${prefixar(cab)}{${miolo}}`;
  }).filter(Boolean).join('\n');
}
// as variáveis do :root passam a valer só dentro da página; font/color do body idem
let estilo = converter(css)
  // os elementos fixos ficam fora do wrapper: recebem as mesmas variáveis
  .replace(new RegExp(`${ID} \\.site-header[^}]*}`, 'g'), '')
  .replace(new RegExp(`${ID} \\.site-footer[^}]*}`, 'g'), '');
// o CTA fixo mora fora de #lp-pos-registro? Não: entra dentro do wrapper (position: fixed funciona igual)

// ── HTML
corpo = corpo.replace(/<div class="rdp">/, `<div class="rdp" id="${ID.slice(1)}">`);
corpo = corpo.replace(/<!--[\s\S]*?-->/g, '');
let finalHtml = `<div id="${ID.slice(1)}" class="rdp">${corpo.replace(/^<div class="rdp"[^>]*>/, '').replace(/<\/div>\s*$/, '')}${fixo.replace(/<!--[\s\S]*?-->/g, '')}</div>`;
finalHtml = finalHtml.replace(/assets\//g, BASE);

const saida = `<!-- Pós em Registro e Documentação Pedagógica · gerado por elementor/gerar.mjs · não editar à mão -->
<link rel="preconnect" href="https://i.ytimg.com">
<style>
${ID}{display:block;}
${estilo}
</style>
${finalHtml}
<script>
${script}
</script>
`;
fs.writeFileSync(SAIDA, saida);
console.log(`widget-html.html: ${(saida.length / 1024).toFixed(1)} KB · imagens em ${BASE}`);
