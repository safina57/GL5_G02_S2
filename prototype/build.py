# Inlines Lucide icons ({{name}}) into src.html -> index.html
import re, pathlib
here = pathlib.Path(__file__).parent
icons = here.parent / "assets" / "icons"
src = (here / "src.html").read_text()
def icon(m):
    svg = (icons / f"{m.group(1)}.svg").read_text()
    svg = re.sub(r"<!--.*?-->", "", svg, flags=re.S).strip()
    svg = re.sub(r'class="[^"]*"', 'class="i"', svg, count=1)
    return re.sub(r"\s+", " ", svg)
out = re.sub(r"\{\{([a-z0-9-]+)\}\}", icon, src)
(here / "index.html").write_text(out)
print("ok", len(out))
