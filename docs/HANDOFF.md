# Glyph: overdracht voor een nieuw gesprek

*Stand van 31 december 2026. Lees dit eerst; daarna CHANGELOG.md (1.0.33, 1.0.32 en "Unreleased") voor de details.*

## Wat Glyph is
Een licht, retro bureaublad op **Debian 13 (trixie)** met **labwc** (Wayland) en **Waybar**, bijna alles
zelf gemaakt in Python + GTK3. Repo: **DRetro83/glyph** (branch `main`). Versie in `VERSION`: **1.0.33**
(uitgebracht 31 december; ISO op release `glyph-iso`). Wat erna kwam staat onder "Unreleased".
Glyph bestaat als bron-installatie (`install.sh`, bijwerken met `glyph-update`), als Debian-pakket
(`glyph-desktop`, release `glyph-desktop`) en als **ISO** (release `glyph-iso`, live + installer Calamares;
sinds 26 dec. **geen** Debian-installer meer in het opstartmenu).
De gebruiker noemt het geheel "Glyph OS": een distributie *gebaseerd op* Debian. Geen Debian-logo als logo;
"Debian GNU/Linux" in GRUB van een geïnstalleerde pc en `/etc/os-release` blijven **bewust** (GRUB_DISTRIBUTOR
bepaalt ook de EFI-map voor Secure Boot; os-release lezen apt e.a.). In de hoekjes staat `GLYPH · DEBIAN 13`.

**Handheld** (Retroid Pocket 6, arm64): de code voor de handheld-modus zit in **deze** repo (`glyph-mode`,
`glyph-home`, `glyph-dock`, `glyph-pin`, `glyph-osk`, `glyph-tint`, labwc-glyph ook voor arm64).
Het **image** voor de RP6 wordt gebouwd in de aparte repo **DRetro83/glyph-handheld** (werkt met pull requests;
bouwt `glyph-desktop` uit de nieuwste `main` van Glyph). De handheld werkt bij via releases, de pc via `main`.

## Hoe we samenwerken
- **Nederlands** met de gebruiker, kort en duidelijk (hij leest op zijn telefoon). Glyph zelf is Engels met
  Nederlandse vertaling (`share/lang/nl.txt`); **Files mag Engels blijven** (keuze van de gebruiker).
- Zegt hij **"niets doen / eerst bespreken"**: alleen bespreken. **"doe maar"**: bouwen.
  Kleine fouten die hij meldt: meteen oplossen.
- Bij nieuwe dingen eerst een **voorbeeld** (een HTML-artifact in Glyph-stijl), dan bouwen.
- Na elk onderdeel testen, committen en pushen, zodat hij met `glyph-update` kan bijwerken
  (daarna het programma opnieuw openen, of afmelden en aanmelden).
- Commits als user `Claude`, eindigen met:
  `Co-Authored-By: Claude <noreply@anthropic.com>`.
- **Er werken meerdere chats tegelijk aan Glyph** (desktop, handheld). Daarom vóór elk werk
  `git fetch --depth 30 origin main && git reset --hard origin/main` (als er geen eigen werk openstaat), en vóór
  elke push `git fetch --depth 10 origin main && git rebase origin/main`. Pushen:
  `git -c push.negotiate=true push -q origin HEAD:main`.
- **Pushen naar main** kan geblokkeerd worden door de veiligheidscontrole als hij er niet uitdrukkelijk "doe maar"/"ja"
  voor zei: vraag dan "Mag ik … pushen?" in een eigen slotalinea. Bestaande tags verplaatsen of overschrijven mag niet.

## Wat er nog openstaat
1. **De gebruiker test op echte hardware** (alles hieronder is alleen zonder scherm / in een VM getest):
   - de 1.0.33-ISO live op zijn NVIDIA-pc, dan installeren en de NVIDIA-driver proberen; 1.0.33 op de handheld (`glyph-handheld-update`);
   - echt scannen en een echte firmware-update;
   - het eigen **open/bewaarvenster** (`glyph-portal`) in Vivaldi (eerst af- en aanmelden, Vivaldi herstarten);
   - Instellingen → **Opslag** en **Opstartprogramma's**, het **vergrootglas** (Super+Alt+8), de
     **firewall-uitzonderingen**;
   - of de **sortering in Files** nu blijft (zie 26 dec.; hij zei eerder dat ze verandert na map in/uit);
   - nog van eerder: Power & lock (scherm uit, slaap, klep, aan/uit-knop), het vinkje
     *Allow running as a program* in Files (werkt volgens hem, ook vanaf de Desk), de ▲-knop.
2. **Volgende release** (1.0.34) als er genoeg verzameld is: `VERSION` verhogen, "## Unreleased" in CHANGELOG
   omzetten naar `## 1.0.34 · … · datum` (laat een lege "## Unreleased" erboven staan). Een wijziging van
   `VERSION` start de pakket- en ISO-builds; de installatietest van de ISO volgt vanzelf. Vraag eerst.
3. **Geen** extra talen (zijn keuze, 26 dec.), geen schermlezer, geen **eigen** mailprogramma.
4. **Mail** (30 dec.; werkt op zijn pc met Thunderbird 153): Thunderbird in Glyph-stijl (`thunderbird_css` en `thunderbird_mail_css` in glyph-theme; optioneel via
   Software, niet standaard). Een mailpaneeltje
   bij de taakbalk (ongelezen mails) is besproken: voorlopig niet ("we laten het zo").
5. **Basis** (30 dec.): printen, scannen, firmware (fwupd), sleutelbos en VPN-venster: lijst `EXTRAS` in install.sh (ook
   Recommends van het .deb), dezelfde namen in de ISO-hook 0900-glyph. Ontbrekende namen worden overgeslagen.
   Daarna, eerst een voorbeeld: keuzescherm in glyph-welcome (Mail aangevinkt, Kantoor, Gamen, Foto en video), NVIDIA-hulp: allebei gebouwd op 31 dec.

## Wat er op 30 en 31 december bij kwam (kort)
- **Printers**: zoeken, wachtrij, PRINT op de taakbalk en meldingen. **Firewall** standaard aan in de ISO; eigen programma's via
  `glyph-admin fw-port on|off NAAM POORT/tcp`, bewaard in `fw_own=` (glyph.conf).
- **Zoeken in Instellingen** (`search_index()` leest de koppen uit het eigen bestand; nieuwe `lab("KOP", "lab")` komen vanzelf mee).
- **Desk in Files** (`DeskView`; zelfde `desk.json` als de taakbalk).
- **Software → UPDATES**: Glyph, systeem en programma's apart; `apt-get --with-new-pkgs upgrade` (anders blijft elke kernel
  achter); per update *Update*/*Skip* (`apt-mark hold`, `flatpak mask`); `restart_needed()`. Op de handheld start *Update Glyph*
  `glyph-handheld-update` en blijft `alsa-ucm-conf` tegengehouden (`OURS`).
- **Systeemgeluiden** (`glyph-sound`): morse (standaard), typewriter, knock, arcade, drop, marimba, musicbox; berekend, geen bestanden.

- **Welkom → APPS** met groepen (Mail, Office, Gaming, Photo & video; `GROUPS` in glyph-welcome), zonder internet wacht de keuze
  (`welcome-apps`). **Thunderbird** meteen in Glyph-stijl: `new_mail_profile()` in glyph-theme.
- **Schermafdruk van een gebied**: eerst de foto, dan kiezen (`glyph-shot-area`; slurp alleen als reserve).
- **NVIDIA** (Instellingen → Beeldscherm): `glyph-gpu` (kaarten uit /sys, welke driver past, welke kaart een programma gebruikt),
  `share/glyph-nvidia` (via `glyph-admin nvidia install|remove`; voortgang in /run/glyph-nvidia, logboek /var/log/glyph-nvidia.log),
  `share/11_glyph_nvidia` (extra keuze in GRUB). Raak `/etc/modprobe.d/nvidia.conf` van Debian nooit aan. Getest met
  namaakpakketten, **nog niet op een echte NVIDIA-kaart**. Live op zijn
  laptop (GTX 1060 mobile + AMD in de Ryzen 9): beeld, 1440p op HDMI en beide kaarten herkend; installeren kan hij daar niet.
  Idee, nog niet gebouwd: op batterij alleen AMD, en "Silent" (NVIDIA uit na een herstart).

## Wat er van 22 tot 29 december bij kwam (kort)
- **Stille modus bij gamen** (mako-modus `game`, glyph-watch `Game`), **één taakbalk** na scherm uit/aan
  (glyph-watch `Screens`), **bekabeld netwerk** in één netwerktegel + meldingen, maar één pop-up tegelijk.
- **GParted** werkt (XWayland persistent, `xhost` voor root), **PiP** altijd bovenop, Desk niet in fullscreen-games.
- **Inlogscherm**: toetsenbord pas na de KEYBOARD-knop, in Glyph-stijl (`extras/boot/sddm/vkstyle`).
- **Uiterlijk**: 9 bestandsiconen (`glyph-fileicons`), 8 vensterkaders + kaderkleur (labwc-patch `+glyph6`,
  ■ als scene-rect), 8 muiswijzers (`glyph-cursors`, thema's Glyph/Glyph-b wisselen), 8 schuifbalken;
  open vensters volgen licht/donker (CSS op USER-1); Instellingen houdt de scrollpositie.
- **Oude programma's weg** (Thunar, Mousepad, Ristretto, xarchiver, xfce4-terminal, Blueman): `bin/glyph-retire`
  (één keer, marker `/var/lib/glyph/retired-1`, alleen als apt niets anders meeneemt; nu ook `libthunarx-3-0`),
  aangeroepen door install.sh en `glyph-apt install` na een nieuwe glyph-desktop .deb. Op de handheld van de
  gebruiker al gedaan + `apt autoremove`. Mappen openen in Files (`inode/directory` in glyph-mimeapps.list).
- **Open/bewaarvenster** voor andere apps: `bin/glyph-portal` (xdg-desktop-portal FileChooser met Files' `Pane`
  in picker-modus; filters, naamvak, vervangen?; valt terug op de GTK-portal bij een fout; `GTK_USE_PORTAL=1`
  in labwc/environment; `glyph.portal` + D-Bus-service in /usr/share; keuze `filechooser=gtk` in glyph.conf).
- **Instellingen**: Opslag (schijven, wat Home vult, prullenbak vanzelf leeg via glyph-watch `Space`, ruimte maken,
  melding bij bijna vol), Opstartprogramma's (`bin/glyph-autostart`, `~/.config/autostart`, uit per item in
  `autostart_off=`), geluid per gebeurtenis (`sound_on_<soort>`, aan/afmelden standaard uit), vergrootglas
  (labwc `<magnifier>`, blijft bij updates), firewall-uitzonderingen (`glyph-admin fw-allow NAAM on|off`, `fw_<naam>`).
- **Files**: foutvenster met volledige melding en uitleg (`fail()`, `EXPLAIN`), lijst veilig leegmaken
  (`clear_store()`: views los van het model), `glyph-files --run BESTAND` (de vraag Run/Run in Terminal/Open, ook
  gebruikt door de Desk), muisknoppen terug/vooruit.

- **Glyph Stamp** (DRetro83/glyph-stamp, zelfde chat als Space): staat in Software onder Glyph. `glyph-get` zet hem in `~/Glyph-Stamp`, daarna werkt hij zichzelf bij.
- **Space** (`bin/glyph-space`, 29 dec., gemaakt in de chat van Glyph Stamp): wat plaats inneemt, als blokken. Ook dubbele
  bestanden, opruimtips, "Wat is er gegroeid?" (tellingen in `~/.local/state/glyph/space`) en "Lang niet aangeraakt".
  **De code woont in DRetro83/glyph-space** (ook los te gebruiken): wijzig het daar, en zet het hier met `./to-glyph.py ../glyph`.
  In Start, Instellingen → Opslag en rechtermuisklik op een map in Files. Alles wat weg mag, gaat eerst naar de prullenbak.

## Andere repo's in dit gesprek (alleen als de gebruiker erom vraagt)
- **DRetro83/glyph-handheld**: PR #131 (glyph-retire in `update-system`) is samengevoegd.
- **DRetro83/DBash** (zijn AI-terminal, eigen chat): op `main` "alles bijwerken" (⤓ N / `models update`) en
  versie 0.4.5 (21f7ba4). De tag `v0.4.5` die hij zelf maakte wijst naar 5eeafe3 (nog 0.4.4) → release-build faalde
  op "Tag must match the version". Tag verplaatsen werd door de veiligheidscontrole geblokkeerd; dat regelt
  de DBash-chat.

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
  Nieuw: `glyph-portal`, `glyph-autostart`, `glyph-retire`, `glyph-fileicons`, `glyph-cursors`, `glyph-disks`.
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
- **Shellvariabelen in `glyph-setup-user`**: `G` is de map `~/.config/glyph`. Een nieuwe `G=` brak het hele
  instellen (1.0.31, gevangen door de installatietest). Kies unieke namen.
- `apt-get --no-remove` weigert óók het gevraagde pakket: om te zien wat apt meeneemt `apt-get -s purge` lezen.
- Bij een `glyph-desktop`-update draait nog het **oude** `glyph-apt` (dpkg vervangt het bestand tijdens het lopen):
  nieuwe stappen daarin werken pas vanaf de update erna.
- In de cloud-shell heeft `python3` geen werkende gi: test met `python3.12` (ook scripts met `#!/usr/bin/env python3`
  via een wrapper in PATH).
- De gebruiker zijn handheld: `ssh glyph@192.168.0.130`; zijn pc-gebruiker heet `vhalron`.
