---
name: pdf-para-markdown
description: Converte um PDF em Markdown (.md) localmente, sem gastar tokens com o conteudo. Use quando o usuario pedir para converter, transformar ou extrair um PDF em Markdown, ou arrastar um PDF (@"caminho\arquivo.pdf") e pedir a conversao.
---

# PDF para Markdown

Conversao local com `pdf2md`. O conteudo do PDF nao passa pelo contexto, entao nao custa tokens.

## Como usar

1. Pegue o caminho do PDF. Se o usuario arrastou o arquivo, o caminho vem na mensagem como `@"C:\...\arquivo.pdf"`.
2. Rode o script (PowerShell):

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File "${CLAUDE_SKILL_DIR}/converter.ps1" -Pdf "<caminho do pdf>"
```

   Para outra pasta de saida, acrescente `-Saida "<pasta>"`. Por padrao o resultado vai para `Downloads/pdf2md-saida`.
3. Responda so com o caminho do `.md` gerado e o tamanho que o script imprimiu.

## Regras

- NAO leia o PDF nem o `.md` gerado, a menos que o usuario peca resumo, edicao ou perguntas sobre o conteudo. Ler gasta tokens.
- Se o script avisar que o arquivo ficou muito pequeno, o PDF provavelmente e escaneado (so imagem). Diga isso ao usuario e ofereca ler as paginas visualmente.
- Limites conhecidos do `pdf2md`: checkboxes marcados nao sao distinguidos, tabelas viram linhas de texto e cabecalhos/rodapes de impressao podem aparecer. Avise so se o usuario reclamar do resultado.
- Se o `pdf2md` nao estiver instalado, o proprio script instala com `npm install -g @opendocsg/pdf2md` (exige Node/npm).
