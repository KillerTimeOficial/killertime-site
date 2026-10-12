#!/usr/bin/env python3
"""Gera /privacidade/ e /termos/ a partir de ../killertime/legal/*-RASCUNHO.md.
Uso (na pasta do site): python3 tools/gerar-legais.py
Os trechos entre [colchetes] viram <mark class="pendente"> (amarelo): são decisões do Edu."""
import html, os, re
RAIZ = os.path.expanduser("~/workspace/killertime/legal")
def inline(t):
    t = html.escape(t, quote=False)
    t = re.sub(r'\*\*(.+?)\*\*', r'<strong>\1</strong>', t)
    t = re.sub(r'`(.+?)`', r'<code>\1</code>', t)
    return re.sub(r'\[([^\]]+)\]', r'<mark class="pendente">[\1]</mark>', t)
def conv(md):
    out, lista, par = [], None, []
    def fecha():
        nonlocal lista, par
        if par: out.append('<p>' + inline(' '.join(par)) + '</p>'); par = []
        if lista: out.append('</%s>' % lista); lista = None
    for l in md.split('\n'):
        if l.startswith('> '): fecha(); continue
        m = re.match(r'^(#{1,3}) (.*)', l)
        if m: fecha(); n = len(m.group(1)); out.append('<h%d>%s</h%d>' % (n, inline(m.group(2)), n)); continue
        m = re.match(r'^- (.*)', l) or None
        if m:
            if par: fecha()
            if lista != 'ul': fecha(); out.append('<ul>'); lista = 'ul'
            out.append('<li>' + inline(m.group(1)) + '</li>'); continue
        m = re.match(r'^\d+\. (.*)', l)
        if m:
            if par: fecha()
            if lista != 'ol': fecha(); out.append('<ol>'); lista = 'ol'
            out.append('<li>' + inline(m.group(1)) + '</li>'); continue
        if not l.strip(): fecha(); continue
        if l.startswith('  ') and lista: out[-1] = out[-1][:-5] + ' ' + inline(l.strip()) + '</li>'; continue
        par.append(l.strip())
    fecha(); return '\n'.join(out)
def pagina(titulo, corpo, desc):
    return f'''<!DOCTYPE html>
<html lang="pt-BR"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>{titulo} — KillerTime</title><meta name="description" content="{desc}"><meta name="robots" content="index,follow">
<link rel="icon" href="/icone-48.png" sizes="48x48" type="image/png"><meta name="theme-color" content="#0B0A10">
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Bricolage+Grotesque:opsz,wght@12..96,800&family=Figtree:wght@400;500;600;700;800&display=swap">
<link rel="stylesheet" href="/estilo.css"></head><body>
<header class="topo"><div class="largura"><a class="marca" href="/"><img src="/icone-96.png" alt="" width="34" height="34">KillerTime</a></div></header>
<main class="texto-legal">{corpo}</main>
<footer class="rodape"><div class="largura"><div>KillerTime · feito no Brasil</div><nav aria-label="Rodapé"><a href="/">Início</a><a href="/suporte/">Ajuda</a><a href="/privacidade/">Privacidade</a><a href="/termos/">Termos</a></nav></div></footer>
</body></html>'''
for md, pasta, t, d in [("POLITICA-DE-PRIVACIDADE-RASCUNHO.md", "privacidade", "Política de privacidade", "Como o KillerTime trata os seus dados."),
                        ("TERMOS-DE-USO-RASCUNHO.md", "termos", "Termos de uso", "Regras de uso do KillerTime.")]:
    os.makedirs(pasta, exist_ok=True)
    corpo = conv(open(os.path.join(RAIZ, md)).read())
    if corpo.startswith("<h1>"): pass
    else: corpo = f"<h1>{t}</h1>\n" + corpo
    open(f"{pasta}/index.html", "w").write(pagina(t, corpo, d))
    print("gerado", pasta)
