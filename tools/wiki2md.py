#!/usr/bin/env python3
"""Make GitHub-readable Markdown copies of the wiki articles.

The articles in wiki/*.wiki are MediaWiki source, meant to be pasted into a
wiki. GitHub renders them, but it turns [[Page]] into a link to "wiki/Page"
(the file is wiki/Page.wiki) and [[File:X.png]] into an image next to the
article (the images are in wiki/images/), so links and images break there.

This writes one docs/wiki/<Name>.md per article, with links to the other
Markdown copies and images taken from wiki/images/, plus docs/wiki/README.md,
an index grouped like the main page. The .wiki files are the source: edit
those and run this again; never edit docs/wiki by hand.

Supported markup: headings, bold/italic, * # ; : lists, tables ({| |+ ! !! |
|| |- with cell attributes, colspan/rowspan, infoboxes), [[Page]],
[[Page|text]], [[Page#Section|text]], [[#Section]], [[File:...]] images,
<gallery>, <code>, <pre>, lines indented with a space, <br>, <ref>/<references/>
(as GitHub footnotes), [url text] links, [[Category:...]], #REDIRECT.
Anything else is left as it is, with a warning.

usage: wiki2md.py               write docs/wiki/ (only files that changed)
       wiki2md.py --check       exit 1 if docs/wiki/ is out of date
       wiki2md.py --check-links check the links, images, anchors and
                                footnotes in docs/wiki/*.md as they are on disk
"""
import argparse, html, os, re, sys, urllib.parse

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
WIKI_DIR = os.path.join(ROOT, 'wiki')
IMG_DIR = os.path.join(WIKI_DIR, 'images')
OUT_DIR = os.path.join(ROOT, 'docs', 'wiki')
IMG_REL = '../../wiki/images/'            # from docs/wiki/ to wiki/images/
MAIN_PAGE = 'VG_Pocket_50-in-1'
HEADER = '<!-- Generated from wiki/%s.wiki by tools/wiki2md.py; do not edit. -->'
INDEX_HEADER = '<!-- Generated from wiki/*.wiki by tools/wiki2md.py; do not edit. -->'
GEN_MARK = 'by tools/wiki2md.py; do not edit. -->'
GALLERY_COLS = 3

PH_RE = re.compile('\x00(\\d+)\x00')
ATTRS_RE = re.compile(r'''^\s*(?:[\w-]+\s*=\s*(?:"[^"]*"|'[^']*'|[^\s"'|]+)\s*)+$''')
IMAGE_OPTS = {'thumb', 'thumbnail', 'frame', 'frameless', 'border', 'left', 'right',
              'center', 'centre', 'none', 'upright', 'baseline', 'middle', 'sub',
              'super', 'top', 'text-top', 'bottom', 'text-bottom'}


# ---------------------------------------------------------------- helpers

def gh_slug(text):
    """GitHub's heading anchor: lower case, punctuation dropped, spaces to -."""
    s = text.strip().lower()
    s = re.sub(r'[^\w\- ]', '', s)
    return s.replace(' ', '-')


def md_plain(md):
    """Visible text of a line of Markdown (for anchors and alt texts)."""
    s = re.sub(r'!\[([^\]]*)\]\([^)]*\)', r'\1', md)
    s = re.sub(r'\[\^[^\]]+\]', '', s)
    s = re.sub(r'\[((?:\\.|[^\]\\])*)\]\([^)]*\)', r'\1', s)
    s = re.sub(r'<[^>]+>', '', s)
    s = re.sub(r'(?<!\\)[*`]', '', s)
    s = re.sub(r'\\(.)', r'\1', s)
    return s


def heading_anchors(md):
    """Anchors GitHub gives to the headings of a Markdown file."""
    seen, out, fence = {}, [], False
    for line in md.split('\n'):
        if line.startswith('```'):
            fence = not fence
            continue
        m = re.match(r'^(#{1,6})\s+(.*?)\s*$', line)
        if not m or fence:
            continue
        base = slug = gh_slug(md_plain(m.group(2)))
        if slug in seen:
            n = seen[base]
            while True:
                n += 1
                slug = '%s-%d' % (base, n)
                if slug not in seen:
                    break
            seen[base] = n
        seen[slug] = 0
        out.append(slug)
    return out


def quotes(line):
    """MediaWiki '' and ''' on one line -> Markdown * and **."""
    parts = re.split(r"('{2,})", line)
    if len(parts) == 1:
        return line
    nb = ni = 0
    for i in range(1, len(parts), 2):
        n = len(parts[i])
        if n == 4:
            parts[i - 1] += "'"
            parts[i] = "'''"
        elif n > 5:
            parts[i - 1] += "'" * (n - 5)
            parts[i] = "'''''"
        n = len(parts[i])
        if n == 2:
            ni += 1
        elif n == 3:
            nb += 1
        else:
            ni += 1
            nb += 1
    if nb % 2 and ni % 2:
        # Like MediaWiki: one ''' is really an apostrophe and a ''.
        first_single = first_multi = first_space = None
        for i in range(1, len(parts), 2):
            if len(parts[i]) != 3:
                continue
            before = parts[i - 1]
            x1 = before[-1:] or ' '
            x2 = before[-2:-1] or ' '
            if x1 == ' ':
                first_space = first_space or i
            elif x2 == ' ':
                first_single = i
                break
            else:
                first_multi = first_multi or i
        pick = first_single or first_multi or first_space
        if pick:
            parts[pick - 1] += "'"
            parts[pick] = "''"
    out, state, buf = [], '', []
    I, B = '*', '**'
    for i, p in enumerate(parts):
        if i % 2 == 0:
            (buf if state == 'both' else out).append(p)
            continue
        n = len(p)
        if n == 2:
            if state == 'i':
                out.append(I); state = ''
            elif state == 'bi':
                out.append(I); state = 'b'
            elif state == 'ib':
                out.append(B + I + B); state = 'b'
            elif state == 'both':
                out.append(B + I + ''.join(buf) + I); buf = []; state = 'b'
            else:
                out.append(I); state += 'i'
        elif n == 3:
            if state == 'b':
                out.append(B); state = ''
            elif state == 'bi':
                out.append(I + B + I); state = 'i'
            elif state == 'ib':
                out.append(B); state = 'i'
            elif state == 'both':
                out.append(I + B + ''.join(buf) + B); buf = []; state = 'i'
            else:
                out.append(B); state += 'b'
        else:
            if state == 'b':
                out.append(B + I); state = 'i'
            elif state == 'i':
                out.append(I + B); state = 'b'
            elif state == 'bi':
                out.append(I + B); state = ''
            elif state == 'ib':
                out.append(B + I); state = ''
            elif state == 'both':
                out.append(I + B + ''.join(buf) + B + I); buf = []; state = ''
            else:
                buf = []; state = 'both'
    if state in ('b', 'ib'):
        out.append(B)
    if state in ('i', 'bi', 'ib'):
        out.append(I)
    if state == 'bi':
        out.append(B)
    if state == 'both':
        out.append(B + I + ''.join(buf) + I + B)
    return ''.join(out)


def escape_plain(text):
    """Escape characters that mean something in Markdown but not in wikitext."""
    # An underscore inside a word (CARTOON_PAL00) is safe; only escape it at
    # a word boundary, where it could start or end emphasis.
    return re.sub(r'[\\`*~\[\]]|(?<![A-Za-z0-9])_|_(?![A-Za-z0-9])',
                  lambda m: '\\' + m.group(0), text)


def code_span(s):
    s = html.unescape(s)
    if '`' not in s:
        return '`%s`' % s
    return '`` %s ``' % s


def md_table(header, rows):
    n = len(header)
    out = ['| ' + ' | '.join(header) + ' |', '|' + '|'.join(['---'] * n) + '|']
    for r in rows:
        out.append('| ' + ' | '.join(r) + ' |')
    return '\n'.join(out)


# ---------------------------------------------------------------- the site

class Site:
    def __init__(self):
        self.pages = sorted(f[:-5] for f in os.listdir(WIKI_DIR) if f.endswith('.wiki'))
        self.page_set = set(self.pages)
        self.page_lower = {p.lower(): p for p in self.pages}
        self.images = sorted(os.listdir(IMG_DIR)) if os.path.isdir(IMG_DIR) else []
        self.image_set = set(self.images)
        self.image_lower = {f.lower(): f for f in self.images}
        self.warnings = []

    def warn(self, page, msg):
        w = 'wiki/%s.wiki: %s' % (page, msg)
        if w not in self.warnings:
            self.warnings.append(w)

    @staticmethod
    def normalize(name):
        n = re.sub(r'[ _]+', '_', name.strip()).strip('_')
        return n[:1].upper() + n[1:]

    def resolve_page(self, name):
        n = self.normalize(name)
        if n in self.page_set:
            return n
        return self.page_lower.get(n.lower())

    def resolve_image(self, name):
        n = self.normalize(name)
        if n in self.image_set:
            return n
        return self.image_lower.get(n.lower())


# ---------------------------------------------------------------- one page

class Page:
    def __init__(self, site, name):
        self.site, self.name = site, name
        with open(os.path.join(WIKI_DIR, name + '.wiki'), encoding='utf-8') as f:
            self.src = f.read()
        self.ph = []            # placeholders: (kind, data)
        self.ref_defs = {}      # footnote label -> raw text
        self.ref_order = []     # labels in order of definition
        self.unnamed = 0
        self.categories = []
        self.title = name.replace('_', ' ')
        self.redirect = None

    def warn(self, msg):
        self.site.warn(self.name, msg)

    # -- placeholders: protect inline constructs from the block parser

    def add(self, kind, data):
        self.ph.append((kind, data))
        return '\x00%d\x00' % (len(self.ph) - 1)

    def ph_of(self, s):
        m = PH_RE.fullmatch(s.strip())
        return self.ph[int(m.group(1))] if m else (None, None)

    def ref_label(self, name):
        name = re.sub(r'[^\w-]', '-', name.strip())
        return name

    def new_ref(self, name, text):
        if name is None:
            while True:
                self.unnamed += 1
                label = str(self.unnamed)
                if label not in self.ref_defs:
                    break
        else:
            label = self.ref_label(name)
        if text is not None:
            if label in self.ref_defs and self.ref_defs[label] is not None:
                if self.ref_defs[label] != text:
                    self.warn('reference "%s" is defined twice with different text; '
                              'the first is used' % label)
            else:
                self.ref_defs[label] = text
                self.ref_order.append(label)
        else:
            self.ref_defs.setdefault(label, None)
        return self.add('ref', label)

    def protect(self, text):
        text = re.sub(r'<pre>(.*?)</pre>', lambda m: self.add('pre', m.group(1)), text, flags=re.S)
        text = re.sub(r'<nowiki>(.*?)</nowiki>', lambda m: self.add('nowiki', m.group(1)), text, flags=re.S)
        text = re.sub(r'<code>(.*?)</code>', lambda m: self.add('code', m.group(1)), text, flags=re.S)
        text = re.sub(r'<ref\s+name\s*=\s*(?:"([^"]*)"|([^\s>/"]+))\s*/>',
                      lambda m: self.new_ref(m.group(1) or m.group(2), None), text)
        text = re.sub(r'<ref(?:\s+name\s*=\s*(?:"([^"]*)"|([^\s>/"]+)))?\s*>(.*?)</ref>',
                      lambda m: self.new_ref(m.group(1) or m.group(2), m.group(3)), text, flags=re.S)
        while True:
            new = re.sub(r'\[\[((?:(?!\[\[|\]\]).)*)\]\]',
                         lambda m: self.add('link', m.group(1)), text, flags=re.S)
            if new == text:
                break
            text = new
        text = re.sub(r'\[((?:https?|ftp)://[^\s\]\x00]+)(?:[ \t]+([^\]\n]*))?\]',
                      lambda m: self.add('ext', (m.group(1), m.group(2))), text)
        text = re.sub(r'(?:https?|ftp)://[^\s<>\[\]\x00|]+',
                      lambda m: self.add('url', m.group(0)), text)
        text = re.sub(r'<br\s*/?>', lambda m: self.add('br', None), text)
        text = re.sub(r'<references\s*/>', lambda m: self.add('references', None), text)
        return text

    # -- inline conversion

    def inline(self, text, ctx='text'):
        text = self.protect(text)
        text = escape_plain(text)
        text = '\n'.join(quotes(l) for l in text.split('\n'))
        return self.expand(text, ctx)

    def expand(self, text, ctx='text'):
        return PH_RE.sub(lambda m: self.render_ph(int(m.group(1)), ctx), text)

    def plain(self, text):
        """Wikitext -> plain text (for alt texts, titles)."""
        return md_plain(self.inline(text))

    def render_ph(self, n, ctx):
        kind, data = self.ph[n]
        if kind in ('code', 'pre'):
            return code_span(data.strip('\n') if kind == 'pre' else data)
        if kind == 'nowiki':
            return escape_plain(html.unescape(data))
        if kind == 'ref':
            return '[^%s]' % data
        if kind == 'link':
            return self.render_link(data)
        if kind == 'ext':
            url, text = data
            if text and text.strip():
                return '[%s](%s)' % (self.inline(text.strip()), url)
            return '<%s>' % url
        if kind == 'url':
            return data
        if kind == 'br':
            return '<br>'
        if kind == 'references':
            return ''
        raise ValueError(kind)

    def section_href(self, section):
        return '#' + gh_slug(section.replace('_', ' '))

    def render_link(self, raw):
        inner = raw.strip()
        colon = inner.startswith(':')
        if colon:
            inner = inner[1:]
        ns = inner.partition(':')[0].strip().lower() if ':' in inner else ''
        if ns == 'category' and not colon:
            self.categories.append(inner.partition(':')[2].partition('|')[0].strip())
            return ''
        if ns in ('file', 'image') and not colon:
            img, caption = self.render_image(inner)
            return img
        target, sep, text = inner.partition('|')
        display = self.inline(text if sep else target.strip())
        page, _, section = target.partition('#')
        if not page.strip():
            return '[%s](%s)' % (display, self.section_href(section))
        resolved = self.site.resolve_page(page)
        if not resolved:
            self.warn('link to missing page [[%s]], written as plain text' % target.strip())
            return display
        href = urllib.parse.quote(resolved + '.md')
        if section:
            href += self.section_href(section)
        return '[%s](%s)' % (display, href)

    def image_path(self, fname):
        resolved = self.site.resolve_image(fname)
        if not resolved:
            self.warn('missing image %s' % fname)
            resolved = self.site.normalize(fname)
        return IMG_REL + urllib.parse.quote(resolved)

    def render_image(self, inner, caption_override=None):
        """[[File:...]] contents -> (Markdown image, caption Markdown or None)."""
        parts = inner.split('|')
        fname = parts[0].partition(':')[2].strip()
        caption = alt = None
        for o in parts[1:]:
            os_ = o.strip()
            low = os_.lower()
            if low in IMAGE_OPTS or re.fullmatch(r'\d*(?:x\d+)?px', low) \
                    or low.startswith(('upright=', 'link=', 'page=', 'class=', 'lang=')):
                continue
            if low.startswith('alt='):
                alt = os_[4:]
                continue
            caption = os_
        if caption_override is not None:
            caption = caption_override
        cap_md = self.inline(caption) if caption else None
        if alt is not None:
            alt_text = self.plain(alt)
        elif cap_md:
            alt_text = md_plain(cap_md)
        else:
            alt_text = fname
        alt_text = re.sub(r'([\[\]\\])', r'\\\1', alt_text)
        return '![%s](%s)' % (alt_text, self.image_path(fname)), cap_md

    # -- blocks

    def image_block(self, img, cap_md):
        if not cap_md:
            return img
        if re.search(r'(?<![*\\])\*(?!\*)', cap_md.replace('**', '')):
            return '%s\\\n_%s_' % (img, cap_md)
        return '%s\\\n*%s*' % (img, cap_md)

    def gallery_block(self, lines):
        items = []
        for ln in lines:
            s = ln.strip()
            if not s:
                continue
            fpart, _, cap = s.partition('|')
            if not re.match(r'(?i)(file|image):', fpart.strip()):
                fpart = 'File:' + fpart
            img, cap_md = self.render_image(fpart.strip(), caption_override=cap.strip())
            items.append((img, (cap_md or '').replace('|', '\\|')))
        if not items:
            return None
        cols = min(GALLERY_COLS, len(items))
        tables = []
        for k in range(0, len(items), cols):
            chunk = items[k:k + cols]
            chunk += [('', '')] * (cols - len(chunk))
            tables.append(md_table([c[0] for c in chunk], [[c[1] for c in chunk]]))
        return '\n\n'.join(tables)

    def table_block(self, lines):
        first = lines[0].strip()
        attrs = first[2:]
        infobox = 'infobox' in attrs
        caption = None
        rows = []            # each: list of [text, header, colspan, rowspan]
        cur = None
        last = None
        for ln in lines[1:]:
            s = ln.strip()
            if s.startswith('|}'):
                break
            if s.startswith('|+'):
                c = s[2:]
                a, sep, rest = c.partition('|')
                caption = (rest if sep and ATTRS_RE.match(a) else c).strip()
                continue
            if s.startswith('|-'):
                cur = None
                continue
            if s.startswith('!'):
                cells = re.split(r'!!|\|\|', s[1:])
                header = True
            elif s.startswith('|'):
                cells = s[1:].split('||')
                header = False
            else:
                if last is not None:
                    last[0] += ' ' + s
                elif s:
                    self.warn('text inside a table outside any cell: %r' % s[:40])
                continue
            if cur is None:
                cur = []
                rows.append(cur)
            for c in cells:
                a, sep, rest = c.partition('|')
                colspan = rowspan = 1
                if sep and ATTRS_RE.match(a):
                    m = re.search(r'colspan\s*=\s*"?(\d+)', a)
                    colspan = int(m.group(1)) if m else 1
                    m = re.search(r'rowspan\s*=\s*"?(\d+)', a)
                    rowspan = int(m.group(1)) if m else 1
                    c = rest
                last = [c.strip(), header, colspan, rowspan]
                cur.append(last)
        # lay the cells out on a grid, filling spans
        grid, taken = [], {}
        for r, row in enumerate(rows):
            out, c = [], 0
            for text, header, cs, rs in row:
                while (r, c) in taken:
                    out.append(taken.pop((r, c)))
                    c += 1
                out.append({'text': text, 'header': header, 'copy': False})
                out.extend({'text': text, 'header': header, 'copy': True} for _ in range(cs - 1))
                for dr in range(1, rs):
                    for dc in range(cs):
                        taken[(r + dr, c + dc)] = {'text': text, 'header': header, 'copy': True}
                c += cs
            while (r, c) in taken:
                out.append(taken.pop((r, c)))
                c += 1
            grid.append(out)
        if taken:
            self.warn('a rowspan runs past the end of a table')
        ncols = max((len(r) for r in grid), default=0)
        for r in grid:
            r.extend({'text': '', 'header': False, 'copy': False} for _ in range(ncols - len(r)))

        def cell_md(cell):
            if cell['copy'] and not cell['header']:
                return ''
            s = self.inline(cell['text'], 'cell').replace('\n', ' ').replace('|', '\\|').strip()
            if cell['header'] and s:
                s = '**%s**' % s
            return s

        nhead = 0
        while nhead < len(grid) and all(c['header'] for c in grid[nhead]) and not infobox:
            nhead += 1
        if nhead:
            header = []
            for j in range(ncols):
                parts = []
                for i in range(nhead):
                    t = grid[i][j]['text']
                    if t and t not in parts:
                        parts.append(t)
                header.append(self.inline(': '.join(parts), 'cell').replace('|', '\\|'))
        elif infobox and caption:
            header = [escape_plain(self.plain(caption)).replace('|', '\\|')] + [''] * (ncols - 1)
            caption = None
        else:
            header = [''] * ncols
        body = [[cell_md(c) for c in r] for r in grid[nhead:]]
        md = md_table(header, body)
        if caption:
            md = '**%s**\n\n%s' % (self.inline(caption), md)
        return md

    def list_block(self, lines):
        groups, cur_kind, cur = [], None, []
        for ln in lines:
            m = re.match(r'^([*#:;]+)\s*(.*)$', ln)
            prefix, text = m.group(1), m.group(2)
            # Top-level ';term' and ':text' (a definition, or just indented
            # text) become a bold line and a block quote, each a paragraph
            # of its own so that Markdown does not run them together.
            if prefix[0] in ';:':
                if cur:
                    groups.append((cur_kind, cur))
                    cur = []
                cur_kind = 'dl'
                if prefix[-1] == ';':
                    term, _, defn = text.partition(' : ')
                    groups.append(('dl', ['**%s**' % self.inline(term.strip())]))
                    if defn.strip():
                        groups.append(('dl', ['> ' + self.inline(defn.strip())]))
                else:
                    depth = len(prefix) - len(prefix.lstrip(':'))
                    groups.append(('dl', ['>' * depth + ' ' + self.inline(text)]))
                continue
            if cur_kind != 'list' and cur:
                groups.append((cur_kind, cur))
                cur = []
            cur_kind = 'list'
            indent = self.list_indent(prefix[:-1])
            last = prefix[-1]
            if last == ';':
                term, _, defn = text.partition(' : ')
                cur.append(indent + '**%s**' % self.inline(term.strip()))
                if defn.strip():
                    cur.append(indent + self.inline(defn.strip()))
                continue
            body = self.inline(text)
            if last == '*':
                cur.append(indent + '- ' + body)
            elif last == '#':
                cur.append(indent + '1. ' + body)
            else:  # ':' continuing a list item
                cur.append(indent + '  ' + body)
        if cur:
            groups.append((cur_kind, cur))
        return '\n\n'.join('\n'.join(g) for _, g in groups)

    @staticmethod
    def list_indent(prefix):
        return ''.join('   ' if ch == '#' else '  ' for ch in prefix)

    def para_block(self, lines):
        md = self.inline('\n'.join(lines))
        out = []
        for l in md.split('\n'):
            l = l.strip()
            l = re.sub(r'^(\d+)([.)])(\s|$)', r'\1\\\2\3', l)
            l = re.sub(r'^([-+>#=])', r'\\\1', l)
            out.append(l)
        return '\n'.join(out)

    def fence(self, text):
        text = PH_RE.sub(lambda m: md_plain(self.render_ph(int(m.group(1)), 'text')), text)
        return '```\n%s\n```' % text

    # -- the whole page

    def convert(self):
        src = self.src.replace('\r\n', '\n')
        m = re.match(r'\s*#REDIRECT\s*\[\[([^\]|#]+)(#[^\]|]*)?(?:\|[^\]]*)?\]\]', src, re.I)
        if m:
            target = self.site.resolve_page(m.group(1))
            self.redirect = target
            if not target:
                self.warn('redirect to missing page %s' % m.group(1))
                body = 'This page is a redirect to %s.' % m.group(1)
            else:
                href = urllib.parse.quote(target + '.md')
                if m.group(2):
                    href += self.section_href(m.group(2)[1:])
                body = 'This page is a redirect to [%s](%s).' % (target.replace('_', ' '), href)
            return '\n'.join([HEADER % self.name, '', '# ' + self.title, '', body, ''])

        text = self.protect(src)
        lines = text.split('\n')
        blocks = []          # (kind, markdown)
        para = []

        def flush():
            if para:
                blocks.append(('p', self.para_block(para)))
                del para[:]

        i = 0
        while i < len(lines):
            line = lines[i]
            s = line.strip()
            kind, data = self.ph_of(s) if s else (None, None)
            if not s:
                flush()
                i += 1
            elif s.startswith('{|'):
                flush()
                j = i + 1
                while j < len(lines) and not lines[j].strip().startswith('|}'):
                    j += 1
                if j == len(lines):
                    self.warn('table without |}')
                tbl = lines[i:j + 1]
                if not blocks and 'infobox' in s:
                    cap = [l.strip()[2:] for l in tbl if l.strip().startswith('|+')]
                    if cap:
                        self.title = self.plain(cap[0]).strip()
                blocks.append(('table', self.table_block(tbl)))
                i = j + 1
            elif re.match(r'<gallery\b[^>]*>', s):
                flush()
                rest = re.sub(r'<gallery\b[^>]*>', '', s, count=1)
                glines = [rest] if rest.strip() else []
                j = i + 1
                if '</gallery>' in rest:
                    glines = [rest.replace('</gallery>', '')]
                    j = i
                else:
                    while j < len(lines) and '</gallery>' not in lines[j]:
                        glines.append(lines[j])
                        j += 1
                    if j < len(lines):
                        before = lines[j].split('</gallery>')[0]
                        if before.strip():
                            glines.append(before)
                g = self.gallery_block(glines)
                if g:
                    blocks.append(('gallery', g))
                i = j + 1
            elif kind == 'pre':
                flush()
                blocks.append(('pre', '```\n%s\n```' % html.unescape(data.strip('\n'))))
                i += 1
            elif line.startswith(' '):
                flush()
                pre = []
                while i < len(lines) and lines[i].startswith(' ') and lines[i].strip():
                    pre.append(lines[i][1:])
                    i += 1
                blocks.append(('pre', self.fence('\n'.join(pre))))
            elif re.match(r'^(={1,6})(.+?)\1\s*$', s):
                flush()
                m = re.match(r'^(={1,6})(.+?)\1\s*$', s)
                level = len(m.group(1))
                blocks.append(('h', (level, self.inline(m.group(2).strip()))))
                i += 1
            elif s[0] in '*#:;' and line[0] in '*#:;':
                flush()
                ll = []
                while i < len(lines) and lines[i][:1] in ('*', '#', ':', ';') and lines[i].strip():
                    ll.append(lines[i])
                    i += 1
                blocks.append(('list', self.list_block(ll)))
            elif kind == 'link' and re.match(r'(?i)\s*(file|image):', data):
                flush()
                img, cap = self.render_image(data.strip())
                blocks.append(('img', self.image_block(img, cap)))
                i += 1
            elif kind == 'link' and re.match(r'(?i)\s*category:', data):
                self.render_link(data)
                i += 1
            elif kind == 'references':
                flush()
                blocks.append(('refs', None))
                i += 1
            elif re.fullmatch(r'-{4,}', s):
                flush()
                blocks.append(('hr', '---'))
                i += 1
            else:
                para.append(line)
                i += 1
        flush()

        # footnote definitions (their text may define more references)
        defs, done = [], set()
        while True:
            todo = [l for l in self.ref_order if l not in done]
            if not todo:
                break
            for label in todo:
                done.add(label)
                defs.append('[^%s]: %s' % (label, self.inline(self.ref_defs[label].strip())))
        for label, t in self.ref_defs.items():
            if t is None:
                self.warn('reference "%s" is used but never defined' % label)

        # categories go before a closing References section, so that the
        # footnotes GitHub puts at the end follow their heading
        cat_block = None
        if self.categories:
            cat_block = ('cat', '*Categories: %s*' % ', '.join(
                escape_plain(c) for c in self.categories))
        heads = [k for k, b in enumerate(blocks) if b[0] == 'h']
        if cat_block:
            if heads and [b[0] for b in blocks[heads[-1] + 1:]] == ['refs'] and defs:
                blocks.insert(heads[-1], cat_block)
            else:
                blocks.append(cat_block)
        if 'refs' not in [b[0] for b in blocks] and defs:
            blocks.append(('refs', None))

        out = [HEADER % self.name, '', '# ' + escape_plain(self.title).replace('\\_', '_')]
        for k, b in blocks:
            if k == 'h':
                level, t = b
                b = '#' * level + ' ' + t
            elif k == 'refs':
                if not defs:
                    continue
                b = '\n'.join(defs)
                defs = []
            out.append('')
            out.append(b)
        md = '\n'.join(out).rstrip('\n') + '\n'
        md = re.sub(r'\n{3,}', '\n\n', md)
        self.check_leftovers(md)
        return md

    def check_leftovers(self, md):
        fence = False
        for line in md.split('\n')[1:]:
            if line.startswith('```'):
                fence = not fence
                continue
            if fence:
                continue
            t = re.sub(r'(`+)(.*?)\1', '', line)
            for pat, what in ((r'\[\[|\]\]', 'unconverted [[ ]]'),
                              (r'\{\{|\}\}', 'template {{ }}'),
                              (r"''", 'unconverted apostrophes'),
                              (r'^\s*\{\||^\s*\|\}', 'table markup'),
                              (r'__[A-Z]+__', 'magic word'),
                              (r'<(?!br>|(?:https?|ftp)://)/?[A-Za-z][^>]*>', 'HTML tag'),
                              (r'\x00', 'placeholder')):
                m = re.search(pat, t)
                if m:
                    self.warn('%s left as is: %r' % (what, t[max(0, m.start() - 20):m.end() + 20]))


# ---------------------------------------------------------------- the index

def build_index(site, titles, redirects):
    with open(os.path.join(WIKI_DIR, MAIN_PAGE + '.wiki'), encoding='utf-8') as f:
        lines = f.read().split('\n')
    groups = []      # [level, heading, [pages]]
    listed = {MAIN_PAGE}
    notes = {}       # page -> its description on a "* [[Page]]: text" line
    conv = Page(site, MAIN_PAGE)
    for line in lines:
        m = re.match(r'^(={2,6})\s*(.+?)\s*\1\s*$', line.strip())
        if m:
            groups.append([len(m.group(1)), m.group(2), []])
            continue
        if not groups:
            continue
        for lm in re.finditer(r'\[\[([^\]|#]*)(?:#[^\]|]*)?(?:\|[^\]]*)?\]\]', line):
            t = lm.group(1)
            if ':' in t:
                continue
            p = site.resolve_page(t)
            if p and p not in groups[-1][2]:
                groups[-1][2].append(p)
                listed.add(p)
        m = re.match(r"^\*\s*(?:''')?\[\[([^\]|#]*)[^\]]*\]\](?:''')?(:.*)$", line)
        if m and site.resolve_page(m.group(1)):
            notes.setdefault(site.resolve_page(m.group(1)), conv.inline(m.group(2)))

    def item(p):
        s = '- [%s](%s)' % (escape_plain(titles[p]).replace('\\_', '_'),
                            urllib.parse.quote(p + '.md'))
        if redirects.get(p):
            s += ' (redirect to %s)' % escape_plain(titles[redirects[p]])
        return s + notes.get(p, '')

    out = [INDEX_HEADER, '',
           '# VG Pocket 50-in-1 wiki (Markdown copy)', '',
           'These files are Markdown copies of the MediaWiki articles in [`wiki/`](../../wiki/), '
           'made so that the articles can be read on GitHub with working links and images. '
           'They are generated by [`tools/wiki2md.py`](../../tools/wiki2md.py) from the `.wiki` '
           'files, which are the source: edit those and run `python3 tools/wiki2md.py` again. '
           'Do not edit the files in this folder by hand.', '',
           'Start at the main page, [%s](%s).' % (escape_plain(titles[MAIN_PAGE]),
                                                   urllib.parse.quote(MAIN_PAGE + '.md'))]
    for k, (level, heading, pages) in enumerate(groups):
        has = bool(pages)
        for lv2, _, p2 in groups[k + 1:]:
            if lv2 <= level:
                break
            has = has or bool(p2)
        if not has:
            continue
        out += ['', '#' * level + ' ' + escape_plain(heading)]
        if pages:
            out.append('')
            out += [item(p) for p in pages]
    rest = [p for p in site.pages if p not in listed]
    if rest:
        out += ['', '## Other pages', '']
        out += [item(p) for p in rest]
    return '\n'.join(out) + '\n'


# ---------------------------------------------------------------- driver

def generate():
    site = Site()
    files, titles, redirects = {}, {}, {}
    for name in site.pages:
        page = Page(site, name)
        files[name + '.md'] = page.convert()
        titles[name] = page.title
        redirects[name] = page.redirect
    files['README.md'] = build_index(site, titles, redirects)
    return files, site.warnings


def is_generated(path):
    try:
        with open(path, encoding='utf-8') as f:
            return GEN_MARK in f.readline()
    except OSError:
        return False


def compare(files):
    """Names of files that differ from disk, and stale generated files."""
    changed = []
    for fn, md in sorted(files.items()):
        p = os.path.join(OUT_DIR, fn)
        try:
            with open(p, encoding='utf-8') as f:
                same = f.read() == md
        except OSError:
            same = False
        if not same:
            changed.append(fn)
    stale = []
    if os.path.isdir(OUT_DIR):
        for fn in sorted(os.listdir(OUT_DIR)):
            if fn.endswith('.md') and fn not in files and is_generated(os.path.join(OUT_DIR, fn)):
                stale.append(fn)
    return changed, stale


def check_links(out=sys.stdout):
    """Check the relative links, images, anchors and footnotes in docs/wiki/*.md."""
    mds = sorted(f for f in os.listdir(OUT_DIR) if f.endswith('.md'))
    texts = {}
    for f in mds:
        with open(os.path.join(OUT_DIR, f), encoding='utf-8') as fh:
            texts[f] = fh.read()
    anchors = {}

    def anchors_of(path):
        if path not in anchors:
            with open(path, encoding='utf-8') as fh:
                anchors[path] = set(heading_anchors(fh.read()))
        return anchors[path]

    n_links = n_images = n_anchors = n_external = n_notes = 0
    broken = []
    link_re = re.compile(r'(!?)\[((?:\\.|[^\]\\])*)\]\(([^)\s]*)\)')
    for f in mds:
        md = texts[f]
        body, fence = [], False
        for line in md.split('\n'):
            if line.startswith('```'):
                fence = not fence
                continue
            if not fence:
                body.append(re.sub(r'(`+)(.*?)\1', '', line))
        body = '\n'.join(body)
        here = os.path.join(OUT_DIR, f)
        for m in link_re.finditer(body):
            is_img, target = m.group(1), m.group(3)
            if re.match(r'[a-z][a-z0-9+.-]*:', target, re.I):
                n_external += 1
                continue
            if is_img:
                n_images += 1
            else:
                n_links += 1
            path, _, anchor = target.partition('#')
            dest = here if not path else os.path.normpath(
                os.path.join(OUT_DIR, urllib.parse.unquote(path)))
            if not os.path.exists(dest):
                broken.append('%s: %s: no such file' % (f, target))
                continue
            if anchor:
                n_anchors += 1
                if not dest.endswith('.md'):
                    broken.append('%s: %s: anchor into a file that is not Markdown' % (f, target))
                elif anchor not in anchors_of(dest):
                    broken.append('%s: %s: no heading with this anchor' % (f, target))
        refs = set(re.findall(r'\[\^([^\]]+)\](?!:)', body))
        defs = set(re.findall(r'^\[\^([^\]]+)\]:', body, re.M))
        n_notes += len(refs)
        for r in sorted(refs - defs):
            broken.append('%s: footnote [^%s] has no definition' % (f, r))
        for d in sorted(defs - refs):
            broken.append('%s: footnote [^%s] is defined but not used' % (f, d))
    for b in broken:
        print('broken: ' + b, file=out)
    print('checked %d files: %d page links, %d images, %d anchors, %d footnotes '
          '(%d external links not checked): %d broken'
          % (len(mds), n_links, n_images, n_anchors, n_notes, n_external, len(broken)), file=out)
    return not broken


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n\n')[0])
    ap.add_argument('--check', action='store_true',
                    help='do not write; exit 1 if docs/wiki/ is out of date')
    ap.add_argument('--check-links', action='store_true',
                    help='only check the links in docs/wiki/*.md as they are on disk')
    args = ap.parse_args()

    if args.check_links:
        sys.exit(0 if check_links() else 1)

    files, warnings = generate()
    for w in warnings:
        print('warning: ' + w, file=sys.stderr)
    changed, stale = compare(files)
    if args.check:
        for fn in changed:
            print('out of date: docs/wiki/' + fn)
        for fn in stale:
            print('stale: docs/wiki/' + fn)
        if changed or stale:
            print('docs/wiki/ is out of date; run python3 tools/wiki2md.py')
            sys.exit(1)
        print('docs/wiki/ is up to date (%d files)' % len(files))
        return
    os.makedirs(OUT_DIR, exist_ok=True)
    for fn in changed:
        with open(os.path.join(OUT_DIR, fn), 'w', encoding='utf-8', newline='\n') as f:
            f.write(files[fn])
    for fn in stale:
        os.remove(os.path.join(OUT_DIR, fn))
    print('docs/wiki/: %d files, %d written, %d removed, %d warnings'
          % (len(files), len(changed), len(stale), len(warnings)))


if __name__ == '__main__':
    main()
