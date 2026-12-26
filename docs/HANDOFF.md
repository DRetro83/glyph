# Glyph: overdracht voor een nieuw gesprek

*Stand van 5 december 2026. Lees dit eerst; daarna CHANGELOG.md (sectie "Unreleased") voor de details.*

## Wat Glyph is
Een licht, retro bureaublad op **Debian 13 (trixie)** met **labwc** (Wayland) en **Waybar**, bijna alles
zelf gemaakt in Python + GTK3. Repo: **DRetro83/glyph** (branch `main`). Versie in `VERSION`: **1.0.10**
(alles sinds 29 november staat onder "Unreleased" in CHANGELOG.md).
Glyph bestaat als bron-installatie (`install.sh`, bijwerken met `glyph-update`), als Debian-pakket
(`glyph-desktop`, release `glyph-desktop`) en als **ISO** (release `glyph-iso`, live + installer Calamares).

**Handheld** (Retroid Pocket 6, arm64): de code voor de handheld-modus zit in **deze** repo (`glyph-mode`,
`glyph-home`, `glyph-dock`, `glyph-pin`, `glyph-osk`, `glyph-tint`, labwc-glyph ook voor arm64).
Het **image** voor de RP6 wordt gebouwd in de aparte repo **DRetro83/glyph-handheld**.

## Hoe we samenwerken
- **Nederlands** met de gebruiker, kort en duidelijk (hij leest op zijn telefoon). Glyph zelf is Engels met
  Nederlandse vertaling (`share/lang/nl.txt`); **Files mag Engels blijven** (keuze van de gebruiker).
- Zegt hij **"niets doen / eerst bespreken"**: alleen bespreken. **"doe maar"**: bouwen.
  Kleine fouten die hij meldt: meteen oplossen.
- Bij nieuwe dingen eerst een **voorbeeld** (een HTML-artifact in Glyph-stijl), dan bouwen.
- Na elk onderdeel testen, committen en pushen, zodat hij met `glyph-update` kan bijwerken
  (daarna het programma opnieuw openen, of afmelden en aanmelden).
- Commits als user `Claude`, eindigen met:
  `Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>` en de `Claude-Session:`-regel.
- **Er werken meerdere chats tegelijk aan Glyph** (desktop, handheld). Daarom vóór elk werk
  `git fetch --depth 30 origin main && git reset --hard origin/main` (als er geen eigen werk openstaat), en vóór
  elke push `git fetch --depth 10 origin main && git rebase origin/main`. Pushen:
  `git -c push.negotiate=true push -q origin HEAD:main`.
- Oude programma's blijven **als reserve** tot hij bevestigt dat de nieuwe goed werken.

## Wat er nog openstaat
1. **De gebruiker test** wat er sinds 30 november bij kwam (lijst hieronder). Wat hij tegenkomt: oplossen.
   Nog niet door hem bevestigd: het vinkje *Allow running as a program* (na de update zag hij het eerst
   niet; waarschijnlijk draaide de oude Files nog), de ▲-knop, en alles van Power & lock op echte hardware
   (scherm uit met wlopm, slaapstand, klep, aan/uit-knop).
2. ~~Aangeboden~~ **gedaan** (26-12-2026): foutvenster met uitleg in Files (`fail()`/`EXPLAIN`), eigen
   open/bewaarvenster (`bin/glyph-portal`, xdg-desktop-portal FileChooser met Files' `Pane`; valt terug op GTK;
   `GTK_USE_PORTAL=1`; keuze `filechooser=gtk`), Instellingen → Opslag, Opstartprogramma's (`bin/glyph-autostart`,
   `~/.config/autostart`, uitzetten via `autostart_off=` in glyph.conf), geluid per gebeurtenis (`sound_on_<soort>`).
   Nog door de gebruiker te testen op echte hardware, vooral het open/bewaarvenster in Vivaldi.
3. ~~Oude programma's eruit~~ **gedaan** (25-12-2026): Thunar, Mousepad, Ristretto, xarchiver, xfce4-terminal
   en Blueman uit `install.sh`; `bin/glyph-retire` haalt ze één keer weg (marker `/var/lib/glyph/retired-1`),
   alleen als apt niets anders mee zou nemen. `pavucontrol` blijft (volume per app), foot en swaylock ook (reserve).
4. Dan **versie 1.0.6**: `VERSION` verhogen, in CHANGELOG "Unreleased" omzetten naar `## 1.0.6 · … · datum`.
   Een wijziging van `VERSION` start de pakket- en ISO-builds en de installatietest.
5. ~~Mogelijk later~~ **gedaan** (26-12-2026): vergrootglas (labwc `ToggleMagnify`, `<magnifier>` blijft bij updates)
   en firewall-uitzonderingen (`glyph-admin fw-allow`, staat in `fw_<naam>` in glyph.conf). Geen extra talen en
   geen schermlezer (zijn keuze). **Geen mailprogramma** (hij gebruikt Vivaldi-mail).

## Wat er van 30 november tot 5 december bij kwam (kort)
- **Meldingen** stapelen dicht op elkaar, net boven de taakbalk (mako `margin`/`outer-margin` in glyph-theme).
- **Start**: categorie **Glyph** bovenaan (je mappen: Home, Downloads …; klik = Files daar), met een lijn
  eronder; Start opent op Glyph; zoeken vindt de mappen ook. Kopregel overal één regel hoog.
- **Files**: download verspringt niet meer (groeiend bestand wordt ter plekke bijgewerkt, scrollpositie
  blijft); *Allow running as a program* in Eigenschappen + scripts starten (in Terminal); ▲ om een schijf te
  koppelen; onthoudt sortering, LIST/GRID, verborgen bestanden, zijbalk en venstergrootte; statusbalk toont
  "hidden files shown"; **Extract to…** kiest de map met Files zelf; sorteren op datum zet mappen en bestanden
  samen (mappen bleven onderaan bij aflopend sorteren); uitgepakte map krijgt de datum van nu;
  terug/omhoog brengt je waar je was, met de map waar je uitkwam geselecteerd.
- **Vensters** van Viewer, Music, Monitor, Software, Help, Disks, Bluetooth, Wi-Fi onthouden hun grootte
  (`glyph_lang.remember_windows()`, `~/.config/glyph/windows.conf`).
- **Menu's**: de hele rij licht op, niet een blok achter elke tekst (glyph-theme + Terminal/Editor/Viewer).
- **Eén taakbalk**: autostart en glyph-dock startten er soms twee tegelijk (`glyph-mode`: flock + check).
- **Power & lock**: scherm uit na (wlopm), slaapstand na (aan de stroom standaard *nooit*, op batterij 15 min),
  klep en aan/uit-knop (`glyph-admin power LID KEY` → `/etc/systemd/logind.conf.d/50-glyph.conf`;
  "Ask" = labwc-keybind XF86PowerOff → glyph-power). Alles in `glyph-idle` (swayidle).
- Uit de andere chats (handheld): handheld-modus, tweede scherm als DeX, PIN-slot, schermtoetsenbord,
  nachtlicht zonder gamma (glyph-tint), helderheid direct, Atril/Timeshift/xfce4-terminal als Recommends.

## Kaart van de code
- `bin/` – alle programma's. Belangrijkste:
  `glyph-settings` (Instellingen; pagina's `page_*`, `cardify()` maakt de inklapbare kaders, elke
  `lab("KOP", "lab")` begint een nieuw kader), `glyph-files` (Files), `glyph-start` (startmenu),
  `glyph-panel` (pop-ups/quick settings), `glyph-theme` (maakt alle kleuren/CSS, `palette.env`, mako-config),
  `glyph-links` (de Desk), `glyph-terminal`, `glyph-viewer`, `glyph-editor`, `glyph-help`,
  `glyph-bluetooth` (+ `--agent`), `glyph-backup`, `glyph-keys`, `glyph-screens`, `glyph-watch`
  (USB, updates, back-up), `glyph-idle` (vergrendelen, scherm uit, slaap), `glyph-mode` (bureaublad/handheld,
  start de taakbalk), `glyph-update`, `glyph-setup-user` (zet gebruikersconfig bij elke update),
  `glyph_lang.py` (vertaling; `hook_gtk()` vertaalt elk label; ook `remember_windows()`).
- `share/` – `lang/nl.txt` (vertalingen), `lang/en.help` + `nl.help` (Hulp-teksten), `applications/*.desktop`,
  `glyph-apt` / `glyph-admin` + `polkit/` (root-taken via pkexec), `apt/10glyph-periodic`.
- `config/` – labwc (`rc.xml`, `autostart`, `menu.xml`), waybar.
- `extras/iso/` – live-build van de ISO, `extras/deb/build.sh` – het pakket. Afhankelijkheden: de
  `PACKAGES`-lijst in `install.sh` (`glyph-update` draait install.sh, dus nieuwe pakketten komen vanzelf).
- Workflows: `deb.yml`, `install-test.yml` (alleen bij wijziging van install.sh e.d. – anders met
  `gh workflow run`), `iso.yml` (bij VERSION of met de hand), `iso-install-test.yml`, `labwc-glyph.yml`.
- Instellingen van de gebruiker: `~/.config/glyph/glyph.conf` (key=value; Files gebruikt `files_*`).

## Valkuilen die we al tegenkwamen
- `glyph_lang.hook_gtk()` vertaalt **elk** label: voor namen van gebruikers/bestanden/mappen de tekst zetten
  met `label.props.label = …` (gaat buiten de hook om), anders wordt bv. "Music" vertaald.
- GTK3 meet een label met `letter-spacing` en spaties als twee regels hoog: **no-break spaces** (U+00A0).
- `set_no_show_all(True)` + `show_all()` op datzelfde widget doet niets: eerst `set_no_show_all(False)`.
- Focus op een widget dat nog niet op het scherm staat: toetsen gaan nergens heen (focus pas na `mapped`).
- Wayland-menu's openen met het oorspronkelijke klik-event (`popup_at_pointer(event)`), niet met `None`.
- De **gtk.css van de gebruiker** (glyph-theme) heeft voorrang (USER, 800) op de CSS van een app
  (APPLICATION, 600), ongeacht specificiteit: wat in glyph-theme staat, wint.
- `Gtk.TreeModelSort` keert de uitkomst van een sorteerfunctie om bij aflopend sorteren: "mappen eerst"
  moet dan zelf terug omgedraaid worden (`_first` in glyph-files).
- Een `flock` in een shell-subshell: het gestarte programma erft fd 9 en houdt het slot vast → `9>&-`.
- Testen zonder scherm: `xvfb-run` met **python3.12** (daar werken gi, Gtk, VTE na
  `apt-get install gir1.2-gtk-3.0 python3-gi-cairo gir1.2-vte-2.91 xdotool`), screenshot met
  `xwd -root | convert`. Pop-upmenu's en dialogen zijn daar zwart (geen compositor): logica testen met een
  klein Python-script dat het programma laadt (`SourceFileLoader`) en functies aanroept.
- Geen netwerk naar packages.debian.org e.d. vanuit de shell; Debian-pakketten: kijk in Ubuntu 24.04
  (`apt-cache policy`), dat is dicht bij trixie.
- De gebruiker zijn pc: Engelse mapnamen (Pictures, Downloads …), Vivaldi als browser, een NTFS-schijf
  `StorageDrive` (/dev/sda1; werd op 5 dec. hersteld met `ntfsfix -d`).
