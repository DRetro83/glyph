# Glyph: overdracht voor een nieuw gesprek

*Stand van 29 november 2026. Lees dit eerst; daarna CHANGELOG.md (sectie "Unreleased") voor de details.*

## Wat Glyph is
Een licht, retro bureaublad op **Debian 13 (trixie)** met **labwc** (Wayland) en **Waybar**, bijna alles
zelf gemaakt in Python + GTK3. Repo: **DRetro83/glyph** (branch `main`). Versie in `VERSION`: **1.0.5**.
Glyph bestaat als bron-installatie (`install.sh`, bijwerken met `glyph-update`), als Debian-pakket
(`glyph-desktop`, release `glyph-desktop`) en als **ISO** (release `glyph-iso`, live + installer Calamares).

## Hoe we samenwerken
- **Nederlands** met de gebruiker, kort en duidelijk (hij leest op zijn telefoon). Glyph zelf is Engels met
  Nederlandse vertaling (`share/lang/nl.txt`); **Files mag Engels blijven** (keuze van de gebruiker).
- Zegt hij **"niets doen / eerst bespreken"**: alleen bespreken. **"doe maar"**: bouwen.
- Bij nieuwe dingen eerst een **voorbeeld** (een HTML-artifact in Glyph-stijl), dan bouwen.
- Na elk onderdeel testen, committen en pushen, zodat hij met `glyph-update` kan bijwerken
  (daarna afmelden en aanmelden).
- Commits als user `Claude`, eindigen met:
  `Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>` en de `Claude-Session:`-regel.
  Pushen: `git -c push.negotiate=true push -q origin HEAD:main`.
- Oude programma's blijven **als reserve** tot hij bevestigt dat de nieuwe goed werken.

## Wat er nog openstaat
1. **De gebruiker test** Glyph op zijn pc en de nieuwe ISO (gebouwd 29-11, naam nog `glyph-1.0.5-amd64.iso`).
   Wat hij tegenkomt: oplossen.
2. Als alles werkt (**"doe maar"**): de **oude programma's eruit** in `install.sh` (en dus pakket en ISO):
   `xfce4-terminal`, `mousepad`, `ristretto`, `xarchiver`, `pavucontrol`, `blueman`. Let op verwijzingen
   (Start-favorieten/NICE in `glyph-start`, `glyph-term`, Settings-lijsten, README).
3. Dan **versie 1.0.6**: `VERSION` verhogen, in CHANGELOG "Unreleased" omzetten naar `## 1.0.6 · … · datum`.
   Een wijziging van `VERSION` start de pakket- en ISO-builds en de installatietest.
4. Mogelijk later (alleen als hij het vraagt): uitzonderingen voor de firewall, toegankelijkheid
   (vergrootglas, schermlezer), meer talen. **Geen mailprogramma** (hij gebruikt Vivaldi-mail).

## Wat er op 29 november bij kwam (kort)
De Desk (links per werkruimte), Glyph Terminal (VTE), Viewer, Editor (GtkSourceView), archieven in Files
(zip/7z/rar als map), mapkleuren, voorbeelden in Files (RASTER), Hulp (Super+F1), screenshots in
Pictures/Screenshots (leeg bij elke start), Bluetooth-koppelhulp (eigen BlueZ-agent), geluid per app,
herstelpunten (Timeshift), back-up van eigen bestanden, firewall (ufw), eigen sneltoetsen, schermen schikken,
updates in de taakbalk (ook een nieuwe Glyph), mpv in Glyph-kleuren, fuzzel weg, "Glyph live" in het
UEFI-menu van de stick, Instellingen met **inklapbare kaders**, scrollbalk, scrollwiel verschuift geen schuifjes.

## Kaart van de code
- `bin/` – alle programma's. Belangrijkste:
  `glyph-settings` (Instellingen; pagina's `page_*`, `cardify()` maakt de inklapbare kaders),
  `glyph-files` (Files: archieven, mapkleuren, voorbeelden), `glyph-start` (startmenu),
  `glyph-panel` (pop-ups/quick settings), `glyph-theme` (maakt alle kleuren/CSS, `palette.env`),
  `glyph-links` (de Desk), `glyph-terminal`, `glyph-viewer`, `glyph-editor`, `glyph-help`,
  `glyph-bluetooth` (+ `--agent`), `glyph-backup`, `glyph-keys`, `glyph-screens`, `glyph-watch`
  (USB, updates, back-up), `glyph-update`, `glyph-setup-user` (zet gebruikersconfig bij elke update),
  `glyph_lang.py` (vertaling; `hook_gtk()` vertaalt elk label).
- `share/` – `lang/nl.txt` (vertalingen), `lang/en.help` + `nl.help` (Hulp-teksten), `applications/*.desktop`,
  `glyph-apt` / `glyph-admin` + `polkit/` (root-taken via pkexec), `apt/10glyph-periodic`.
- `config/` – labwc (`rc.xml`, `autostart`, `menu.xml`), waybar.
- `extras/iso/` – live-build van de ISO (+ `config/hooks/normal/9000-glyph-names.hook.binary`),
  `extras/deb/build.sh` – het pakket. Afhankelijkheden: de `PACKAGES`-lijst in `install.sh`.
- Workflows: `deb.yml`, `install-test.yml` (alleen bij wijziging van install.sh e.d. – anders met
  `gh workflow run`), `iso.yml` (bij VERSION of met de hand), `iso-install-test.yml`.

## Valkuilen die we al tegenkwamen
- `glyph_lang.hook_gtk()` vertaalt **elk** label: voor namen van gebruikers/bestanden de originele
  `Gtk.Label.set_text` bewaren vóór de hook (`_raw_set_text`), anders wordt bv. "Music" vertaald.
- GTK3 meet een label met `letter-spacing` en spaties als twee regels hoog: **no-break spaces** (U+00A0).
- `set_no_show_all(True)` + `show_all()` op datzelfde widget doet niets: eerst `set_no_show_all(False)`.
- Focus op een widget dat nog niet op het scherm staat: toetsen gaan nergens heen (focus pas na `mapped`).
- Wayland-menu's openen met het oorspronkelijke klik-event (`popup_at_pointer(event)`), niet met `None`.
- Testen zonder scherm: headless labwc + grim (`/tmp/wl-shot.sh` in de oude sessie); een tweede
  virtuele-muis-sleep in dezelfde sessie lukt niet (testartefact, geen Glyph-fout).
- De gebruiker zijn pc: Engelse mapnamen (Pictures, Downloads …), Vivaldi als browser.
