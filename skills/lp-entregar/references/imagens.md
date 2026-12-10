# Imagens: WebP até 200 KB

Regra do repositório: toda imagem raster (PNG, JPG, GIF, AVIF, HEIC) vira WebP com ffmpeg, até 200 KB por arquivo.
SVG continua SVG. Exceções: `favicon*`, `apple-touch-icon*` e `og-image*`, que ficam no formato que a plataforma
pede. Os arquivos de `_marca/` e `_design-system/` são oficiais e não são convertidos.

## Comando

```powershell
# foto de seção: até 1600 px de largura
ffmpeg -y -i entrada.jpg -vf "scale='min(1600,iw)':-2" -c:v libwebp -quality 78 -compression_level 6 saida.webp

# imagem de fundo do hero: até 1920 px
ffmpeg -y -i hero.png -vf "scale='min(1920,iw)':-2" -c:v libwebp -quality 75 -compression_level 6 hero.webp

# PNG com transparência ou arte com texto: sem perda visível
ffmpeg -y -i selo.png -c:v libwebp -lossless 0 -quality 90 -compression_level 6 selo.webp
```

Acima de 200 KB: baixe `-quality` de 5 em 5 até 60; se ainda passar, reduza a largura (1280 px numa foto de seção
costuma bastar). GIF animado vira vídeo (`.mp4` ou `.webm`) com `autoplay muted loop playsinline`, não WebP.

## Depois de converter

- Troque as referências no HTML e no CSS e confira a página no navegador.
- Apague o original da pasta da LP. Se for material de trabalho que vale guardar, ele vai para o acervo, não para o
  repositório.
