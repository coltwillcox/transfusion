#!/usr/bin/env python3
"""Turn lang/*.lang into src/i18n/langs.blood: a Blood binary cannot carry
files, so each language's text goes in as a string. sr-cyrl.lang is made
from sr.lang first, letter by letter, keeping {names}, keys and codes.

Run it after changing a .lang file:  python3 tools/lang.py
With --check it only says whether the generated files are current and every
language has every string; --ids lists the strings."""
import os, re, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LANG = os.path.join(ROOT, "lang")
OUT = os.path.join(ROOT, "src", "i18n", "langs.blood")
# The languages, in the order Options shows them (fm84's), each with its name
# in itself. sr-cyrl is made from sr; the rest are files of their own.
LANGS = [("en", "English"), ("sr", "Srpski (latinica)"), ("tr", "Türkçe"), ("nb", "Norsk bokmål"), ("de", "Deutsch"), ("it", "Italiano"), ("el", "Ελληνικά"),
         ("fr", "Français"), ("sl", "Slovenščina"), ("hr", "Hrvatski"), ("mk", "Македонски"), ("hu", "Magyar"), ("sk", "Slovenčina"), ("cs", "Čeština"),
         ("pl", "Polski"), ("sv", "Svenska"), ("es", "Español"), ("pt", "Português (Brasil)"), ("nl", "Nederlands"), ("da", "Dansk"), ("ga", "Gaeilge"), ("ro", "Română"), ("bg", "Български"), ("sr-cyrl", "Српски (ћирилица)")]
SOURCES_LANG = [c for c, _ in LANGS if c not in ("en", "sr-cyrl")]

PAIRS = [("Lj", "Љ"), ("LJ", "Љ"), ("lj", "љ"), ("Nj", "Њ"), ("NJ", "Њ"), ("nj", "њ"),
         ("Dž", "Џ"), ("DŽ", "Џ"), ("dž", "џ")]
ONE = dict(zip("ABVGDĐEŽZIJKLMNOPRSTĆUFHCČŠabvgdđežzijklmnoprstćufhcčš",
               "АБВГДЂЕЖЗИЈКЛМНОПРСТЋУФХЦЧШабвгдђежзијклмнопрстћуфхцчш"))
# Kept as written: {names}, key names, units and words that stay Latin.
KEEP = re.compile(r"\{[a-z_]+\}|\b(?:F\d+|Esc|Ctrl|Shift|Alt|Tab|Enter|Space|Del|Ins|Home|End|PgUp|PgDn|"
                  r"Backspace|DHT|PEX|UPnP|NAT-PMP|TCP|UDP|uTP|v1|v2|BitTorrent|HTTP|BPM|KiB/s|MiB/s|B/s|GiB|MiB|KiB|ETA|"
                  r"IP|URL|UTF-8|Transfusion|qBittorrent|Synthwave|[A-Z])\b|\.torrent\b|\.added\b|\b[Pp]eer|\b[Ss]eed|(?<=  )[a-z](?=  )")


def cyrillic(text):
    out, at = [], 0
    for m in KEEP.finditer(text):
        out.append(letters(text[at:m.start()]))
        out.append(m.group(0))
        at = m.end()
    out.append(letters(text[at:]))
    return "".join(out)


def letters(s):
    for a, b in PAIRS:
        s = s.replace(a, b)
    return "".join(ONE.get(c, c) for c in s)


def make_cyrillic(latin):
    lines = []
    for line in latin.splitlines():
        if line.startswith("msgstr"):
            word, _, rest = line.partition(" ")
            lines.append(word + " " + cyrillic(rest.lstrip(" ")) if rest else line)
        elif line.startswith("# Transfusion na srpskom, latinicom."):
            lines.append("# Transfusion на српском, ћирилицом (made from sr.lang by tools/lang.py).")
        else:
            lines.append(line)
    return "\n".join(lines) + "\n"


def blood_string(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"').replace("$", "\\$").replace("\n", "\\n") + '"'


def generate():
    texts = {c: open(os.path.join(LANG, c + ".lang"), encoding="utf-8").read() for c in SOURCES_LANG}
    texts["sr-cyrl"] = make_cyrillic(texts["sr"])
    files = {os.path.join(LANG, "sr-cyrl.lang"): texts["sr-cyrl"]}
    n = len(LANGS)
    body = ["namespace transfusion.i18n", "",
            "// Made by tools/lang.py from lang/*.lang: change those, then run it.", "",
            "/// The languages there are, by code, in the order Options shows them,",
            "/// and each one's name in itself.",
            f"pub const CODES: [str; {n}] = [" + ", ".join(blood_string(c) for c, _ in LANGS) + "]",
            f"pub const NAMES: [str; {n}] = [" + ", ".join(blood_string(m) for _, m in LANGS) + "]", "",
            "/// The `.lang` text of language `code`; \"\" for English and unknowns.",
            "pub fn source_of(code: str) -> str {"]
    for c, _ in LANGS:
        if c != "en":
            body.append(f"    if code == \"{c}\" {{ return {blood_string(texts[c])} }}")
    body += ["    \"\"", "}", ""]
    files[OUT] = "\n".join(body)
    return files


# Where the interface's English is: calls that translate what they get, and
# the lists of labels. `--ids` prints it all; `--check` also fails when
# a language's file lacks any of it.
SOURCES = ["src/ui/view.blood", "src/ui/app.blood", "src/ui/settings.blood", "src/ui/post.blood", "src/ui/intake.blood", "src/ui/rss.blood", "src/ui/menu.blood", "src/ui/toolbar.blood", "src/ui/statusbar.blood", "src/model/model.blood"]
CALLS = re.compile(r"\b(?:app\.(?:t|tf|tn|say|muted_line|field|checkbox|panel|dialog_box|field_label|limits_label|check_field)|small_table)\(")
LISTS = {"STATUS_FILTERS": 1, "COLUMNS": 1, "OPTION_LABELS": 1, "BADGE_NAMES": 1, "HINTS": 2, "HELP_KEYS": 2,
         "PALETTE_COMMANDS": 3, "SCHEDULE_DAYS": 1, "LIMIT_LABELS": 1,
         "AUTO_LABELS": 1, "AUTO_EMPTY": 1, "AUTO_NOTES": 1, "MAKE_LABELS": 1, "TAG_LABELS": 1, "RULE_LABELS": 1, "TOOL_BUTTONS": 3, "TOOLBAR_MODES": 1, "STATUS_ITEMS": 1, "OPTION_SECTIONS": 1, "ENCRYPTION_MODES": 1, "OWN_LABELS": 1, "OWN_EMPTY": 1, "PROMPT_TEXTS": 1, "LAYOUT_MODES": 1, "OPTION_HELP": 1}
LITERAL = re.compile(r'"((?:[^"\\]|\\.)*)"')


def call_args(text, at):
    """The text of the call's arguments from `at` (just past "("), and
    whether a `[(` (the {name} values of tf and tn) starts inside."""
    depth, i = 1, at
    while i < len(text) and depth:
        c = text[i]
        if c == '"':
            i += 1
            while i < len(text) and text[i] != '"':
                i += 2 if text[i] == "\\" else 1
        elif c in "([{":
            depth += 1
        elif c in ")]}":
            depth -= 1
        i += 1
    return text[at:i - 1]


def wanted(s):
    return re.search(r"[A-Za-z]{2}", s) and not re.fullmatch(r"[A-Z]-[A-Za-z]+|[a-z_]+|\{[a-z_]+\}", s)


# What the patterns above miss: words passed around before they are shown.
EXTRA = ["PEAK DOWNLOAD", "PEAK UPLOAD", "MOST DONATED", "Working", "Not working", "Updating", "Not contacted",
         "Categories", "Path", "Priority", "always", "none", "hidden", "shown", "Colors", "forced",
         "For this session only", "Not saved: no folder for settings (is HOME set?)", "Not saved: fix or remove", "Saved on quit to", "Saved to",
         "F2  a  paste", "v  right-click header", "Mouse", "unlimited", "Type to filter by name", "What it is, for whoever gets it", "Mixed; type or ↑↓ to set one", "None (↑↓ to choose)", "The default folder", "Space or comma between", "Hide",
         "No network address a phone could reach", "Could not listen for the phone", "No random numbers for the link", "Could not keep the phone's file in {path}"]


def ids():
    found = set(EXTRA)
    others = set()
    for path in SOURCES:
        text = open(os.path.join(ROOT, path), encoding="utf-8").read()
        for m in CALLS.finditer(text):
            args = call_args(text, m.end())
            # Not the names in tf's [("name", value)] list.
            args = re.sub(r"\[\(.*", "", args, flags=re.S)
            for lit in LITERAL.findall(args):
                if "$" not in lit and wanted(lit):
                    found.add(lit)
        for name, step in LISTS.items():
            # Up to the "]" that closes the list: one ending a line, or the
            # line itself for a one-line list (key names can hold a "]").
            m = re.search(r"pub const " + name + r": \[str; \d+\] = \[(.*?)(?:\n\]|\]\n)", text, re.S)
            if m:
                lits = LITERAL.findall(m.group(1))
                for k, lit in enumerate(lits):
                    take = k % step == (1 if step == 2 else 0)
                    if take and wanted(lit):
                        found.add(lit)
        for m in re.finditer(r"(?:\.[A-Z][A-Za-z]* => |status = )\"([A-Z][^\"]*)\"", text):
            found.add(m.group(1))
        # Dialog footers: key, label pairs, in keys_row(mut f, [...], row)
        # or in a `let keys: Vec<str> = ...` built for one (one list per
        # line, or one list per branch).
        footers = [m.group(1) for m in re.finditer(r"keys_(?:line|row)\((?:mut f, )?\[(.*?)\](?:\)|, )", text)]
        for m in re.finditer(r"let keys: Vec<str> = (.*?)\n    app\.keys_row", text, re.S):
            footers += re.findall(r"\[([^\[\]]*)\]", m.group(1))
        for body in footers:
            lits = LITERAL.findall(body)
            for k in range(1, len(lits), 2):
                found.add(lits[k])
        # Menu entries: item("Label", "hint", "key") and MenuItem { label: "Label" }.
        for m in re.finditer(r'\bitem\("((?:[^"\\]|\\.)*)"|\blabel: "((?:[^"\\]|\\.)*)"', text):
            lit = m.group(1) or m.group(2)
            if lit and wanted(lit):
                found.add(lit)
        # tn's second string is the English plural, not an entry of its own.
        for m in re.finditer(r'app\.tn\("(?:[^"\\\\]|\\\\.)*", "((?:[^"\\\\]|\\\\.)*)"', text):
            others.add(m.group(1))
    return sorted(found - others, key=str.lower)


def translated(code):
    text = open(os.path.join(LANG, code + ".lang"), encoding="utf-8").read()
    return {line.split(None, 1)[1] for line in text.splitlines() if line.startswith("msgid ") and len(line.split(None, 1)) > 1}


def main():
    if "--ids" in sys.argv:
        for s in ids():
            print(s)
        return
    files = generate()
    stale = [p for p, t in files.items() if not os.path.exists(p) or open(p, encoding="utf-8").read() != t]
    if "--check" in sys.argv:
        for p in stale:
            print("stale:", os.path.relpath(p, ROOT))
        wanted_ids = ids()
        missing = []
        for code in SOURCES_LANG:
            have = translated(code)
            for s in wanted_ids:
                if s not in have:
                    missing.append(s)
                    print(f"not in {code}.lang:", s)
        sys.exit(1 if stale or missing else 0)
    for p in stale:
        open(p, "w", encoding="utf-8").write(files[p])
        print("wrote", os.path.relpath(p, ROOT))


main()
