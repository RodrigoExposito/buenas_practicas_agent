#!/usr/bin/env python3
"""Comprueba que los links relativos y las anclas de los .md del repo resuelvan.

Uso: python3 tests/check-links.py [raíz]   (por defecto, la raíz del repo)
Sale con 1 si hay algún link roto. Ignora links externos (http, mailto) y lo que está en bloques de código.
"""
import pathlib
import re
import sys

# Rutas que el README ya enlaza y se crean en la Fase 3 (grabación y ejemplo real).
# Borrar cada una cuando exista: a partir de ahí se chequea como cualquier otra.
PENDIENTES = {"docs/assets/demo.gif", "ejemplos/facturas-freelance"}

LINK = re.compile(r"!?\[[^\]]*\]\(([^)\s]+)\)")
HEADING = re.compile(r"(?m)^#{1,6} (.+)$")
EXPLICIT_ID = re.compile(r'<a id="([^"]+)"')
CODE_BLOCK = re.compile(r"```.*?```", re.DOTALL)
INLINE_CODE = re.compile(r"`[^`\n]*`")


def github_slug(heading):
    text = INLINE_CODE.sub(lambda m: m.group(0).strip("`"), heading).strip().lower()
    text = re.sub(r"[^\w\- ]", "", text)
    return text.replace(" ", "-")


def anchors_of(path):
    text = path.read_text(encoding="utf-8")
    ids = set(EXPLICIT_ID.findall(text))
    ids.update(github_slug(h) for h in HEADING.findall(CODE_BLOCK.sub("", text)))
    return ids


def broken_links(root):
    for md in sorted(root.rglob("*.md")):
        if ".git" in md.parts:
            continue
        text = INLINE_CODE.sub("", CODE_BLOCK.sub("", md.read_text(encoding="utf-8")))
        for target in LINK.findall(text):
            if re.match(r"^[a-z][a-z0-9+.-]*:", target):
                continue
            path, _, fragment = target.partition("#")
            dest = (md.parent / path).resolve() if path else md
            rel = dest.relative_to(root).as_posix() if dest.is_relative_to(root) else str(dest)
            where = f"{md.relative_to(root)} -> {target}"
            if not dest.exists():
                if rel.rstrip("/") not in PENDIENTES:
                    yield f"ROTO        {where}"
            elif fragment and dest.suffix == ".md" and fragment not in anchors_of(dest):
                yield f"ANCLA ROTA  {where}"


def main():
    root = pathlib.Path(sys.argv[1] if len(sys.argv) > 1 else pathlib.Path(__file__).parent.parent).resolve()
    errors = list(broken_links(root))
    for line in errors:
        print(line)
    print(f"check-links: {len(errors)} link(s) roto(s)")
    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main())
