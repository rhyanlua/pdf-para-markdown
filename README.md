# pdf-para-markdown

Plugin do [Claude Code](https://claude.com/claude-code) que converte PDF em Markdown **localmente**. O conteúdo do PDF não passa pelo modelo, então a conversão não gasta tokens.

Por baixo ele usa o [`@opendocsg/pdf2md`](https://www.npmjs.com/package/@opendocsg/pdf2md).

## Requisitos

- [Node.js](https://nodejs.org) (com `npm`)
- PowerShell (já vem no Windows)

Se o `pdf2md` ainda não estiver instalado, o script instala sozinho na primeira vez.

## Instalação

No Claude Code:

```
/plugin marketplace add rhyanlua/pdf-para-markdown
/plugin install pdf-para-markdown@pdf-para-markdown
```

## Como usar

Arraste um PDF para o chat e peça "converta para markdown". O Claude roda o script e responde só com o caminho do `.md` gerado.

Por padrão o resultado vai para `Downloads/pdf2md-saida`.

Você também pode rodar o script direto, sem o Claude:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File skills/pdf-para-markdown/converter.ps1 -Pdf "C:\caminho\arquivo.pdf"
```

Para escolher a pasta de saída, acrescente `-Saida "C:\minha\pasta"`.

## Limitações

- PDFs escaneados (só imagem) não têm texto e saem quase vazios.
- Checkboxes marcados não são distinguidos dos não marcados.
- Tabelas viram linhas de texto simples.
- Cabeçalhos e rodapés de impressão podem aparecer no resultado.

## Licença

MIT
