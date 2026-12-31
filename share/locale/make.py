#!/usr/bin/env python3
"""Makes glyph_en and glyph_nl: short words for the password box (mate-polkit), as gettext .mo files.

config/labwc/autostart puts them in front of your own language, so only these sentences change."""
import struct
from pathlib import Path

LONG = "An application is attempting to perform an action that requires privileges. Authentication %s required to perform this action."
WHO = ("is", "as one of the users below is", "as the super user is")
WORDS = {"glyph_en": ("Type your password to go on.", "Choose who you are and type that password.", "Type the administrator's password to go on."),
         "glyph_nl": ("Typ je wachtwoord om verder te gaan.", "Kies wie je bent en typ dat wachtwoord.", "Typ het wachtwoord van de beheerder om verder te gaan.")}
for lang, words in WORDS.items():
    msgs = sorted({"": "Content-Type: text/plain; charset=UTF-8\n", **{LONG % w: t for w, t in zip(WHO, words)}}.items())
    pairs = [(a.encode(), b.encode()) for a, b in msgs]
    n, pos = len(pairs), 28 + 16 * len(pairs)
    tables, data = [], b""
    for k in (0, 1):
        for p in pairs:
            tables.append(struct.pack("<2I", len(p[k]), pos + len(data)))
            data += p[k] + b"\0"
    f = Path(__file__).parent / lang / "LC_MESSAGES" / "mate-polkit.mo"
    f.parent.mkdir(parents=True, exist_ok=True)
    f.write_bytes(struct.pack("<7I", 0x950412DE, 0, n, 28, 28 + 8 * n, 0, 0) + b"".join(tables) + data)
