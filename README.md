# killertime-site

Landing page do KillerTime (https://killertime.com.br): HTML simples, sem build, para o GitHub Pages
(o mesmo jeito do bookzin-site). Montado em 12/10/2026. **NÃO está publicado.**

| página | pra quê |
|---|---|
| `/` | apresentação do app |
| `/suporte/` | ajuda e contato (a App Store exige a URL de suporte) |
| `/privacidade/` | política (a App Store exige a URL); gerada de `killertime/legal/POLITICA-DE-PRIVACIDADE-RASCUNHO.md` |
| `/termos/` | termos de uso; idem |

## Antes de publicar
1. Preencher o que está em amarelo (`mark.pendente`): `grep -rn pendente privacidade termos`. São decisões do Edu
   (responsável, e-mail, idade mínima, prazos, data). Depois, regenerar: `python3 tools/gerar-legais.py`.
2. O e-mail `contato@killertime.com.br` (botão "Me avise" e página de ajuda) só funciona quando houver encaminhamento.
3. As telas em `app/` são do app real (simulador, lista do Edu, com o nome dele). Trocar se preferir uma lista de demonstração.
4. Quando o app estiver na App Store: trocar a seção `#baixar` pelo botão da loja e o aviso "Em breve".

## Imagens
- `og.png` (link no WhatsApp): `swift tools/GerarOG.swift`.
- `mascote/`: cópias reduzidas (640 px) de `killertime/design/assets/mascote/`.

## Publicar
Repositório público `KillerTimeOficial/killertime-site`, Pages na `main`, pasta `/`; no Registro.br:
quatro registros A (185.199.108.153, .109.153, .110.153, .111.153) e CNAME `www` → `killertimeoficial.github.io`.
Antes, trocar o MX `0 .` do domínio se o e-mail de contato for ser recebido. Depois, marcar "Enforce HTTPS".
