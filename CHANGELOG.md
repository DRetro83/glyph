# Changelog

## Unreleased

- **Space shows more than blocks**: *Disks* (partitions, free room, how healthy a disk is and how fast it reads), *Programs* by size with your games, and *Clean the system* (update files, packages nothing uses, the old system log, unused Flatpak parts). A line at the top says when a drive is nearly full. And *Compare with…* puts two folders next to each other: is everything of one also in the other, then you can do without it
- **Buttons in Audacious and other older GTK programs are readable again**: programs that run through XWayland took the icon set, pointer and font that KDE had written down, not Glyph's. Now they get Glyph's (`xsettingsd`, only in the Glyph session; KDE keeps its own)
- **Glyph Stamp in Software**, under Glyph: put an ISO on a USB stick or an IMG on an SD card, wipe sticks and keep a copy of them. It lives in the folder *Glyph-Stamp* in your Home and updates itself
- **Choose the font**: Settings → Appearance → Font has seven, each with an example: IBM Plex Mono, Workbench (Amiga), Share Tech Mono, DotGothic16, Courier Prime, Space Mono and Nova Mono. The taskbar, menus, title bars, every Glyph window and the terminal change along, open windows too. Signs a font does not have come from IBM Plex Mono
- **The stick's boot menu says just *Glyph live***, without "amd64": that is every 64-bit PC, with Intel too

## 1.0.33 · NVIDIA with one button, a welcome that asks what you do, better screenshots · 2026-12-31

- **Graphics card**: Settings → Display shows the card in your PC. For NVIDIA, one button installs NVIDIA's own driver from Debian: a restore point first, everything back when it does not fit, and *Glyph, without the NVIDIA driver* in the start-up menu for when the screen stays black. Intel and AMD need nothing
- **Two graphics cards**: games use the fast one by themselves; or choose one card for everything, or for a single program (right-click it in Start)

- **A screenshot of an area shows the screen as it was**: the picture is taken first and then you choose, so the window stays lit up and an open menu stays in the picture (choosing took the keyboard: windows went grey, menus closed)
- **Shorter words in the password box**

- **Welcome asks what you use the computer for**: Mail, Office, Gaming, Photo & video, one tick each, with *Change* for single programs. Without internet your choice waits for the next sign-in
- **Every tick box has the Glyph colour**: some were blue
- **Thunderbird opens in the Glyph look from its very first start** (after installing it with Welcome or Software)

## 1.0.32 · Mail, printing, search in Settings, the Desk in Files, updates one by one, new sounds · 2026-12-31

- **On a handheld** *Update Glyph* starts the handheld's own updater (also the kernel, Arcade and Wine), and Software leaves its sound profiles alone
- **New system sounds**: Morse (the standard one: every sound is a letter), Typewriter, Knock, Arcade, Drop, Marimba and Music box, in place of the three from before. Settings → Sound → *System sounds*
- **Kernel updates work in Software**: *Update all* skipped a new kernel, and only a terminal could install it. Now it goes along, the old kernel stays in the start-up menu, and Software says when a restart is needed
- **Update Glyph in Software**: UPDATES has three parts, Glyph itself, the system and your programs
- **Update one thing, or skip it**: in Software → UPDATES every update has *Update* and *Skip*. What you skip stays visible under SKIPPED with *Allow again*; it holds for *Update all* and the terminal too
- **The Desk inside Files**: *Desk* in the side panel shows your links in the window itself, of every workspace. Drop files, folders or web links on it and they stay there as links, the same as on DESK on the taskbar; a folder opens in the window, Back brings you to where you were
- **Search in Settings**: a search box above the pages (Ctrl+F) finds every setting, in English and in your own language, and opens the page at the right place
- **Your own firewall exceptions**: Settings → Privacy → *Firewall programs* shows which of your programs wait for other computers, with a switch to let one in; or type a port yourself
- **Mail in Start**: Thunderbird is called *Mail* there, and you still find it by its own name. Without a mail program, *Mail* opens Software where you can choose one
- **Printing and scanning are there from the start**: network and USB printers and scanners are found by themselves (CUPS, ipp-usb, sane-airscan). Settings → Printers has *Scan…*, and says so when the firewall keeps a network printer away. *Look on the network* also finds printers that do not announce themselves (often a printer on Wi-Fi and a PC on the cable) and adds one with a click. While something prints, the taskbar says **PRINT**; a message tells you when it is done, and what is wrong when the printer stops (no paper, a jam, switched off). The waiting jobs are in Settings → Printers, with *Cancel*
- **Firmware updates**: Settings → Updates → *Look for firmware updates* shows new versions for the BIOS, SSDs, docks and mice (fwupd) and installs them when you say so
- **A keyring for passwords**: programs that support it keep their passwords locked until you sign in (gnome-keyring). Not next to KDE, which has its own wallet
- **The firewall is on in a new installation from the ISO**; off or with exceptions in Settings → Privacy. On a PC that already has Glyph nothing changes
- **The ISO has the firmware for newer NVIDIA cards**, so more PCs show a picture from the start
- **VPN and a fixed IP address**: Settings → Network → *Advanced…* is always there now, with OpenVPN and WireGuard
- **Thunderbird in the Glyph look**: the mail program from Software (Mail) follows your mode and system colour, like Firefox: Glyph's colours and font, square corners, the first letter of every folder in a tile, letters in the bar on the left, and Glyph's own title bar. The calendar, address book, settings and the window you write in follow too, and messages in plain text; messages with their own look keep it. Tags, warnings and junk use Glyph's own rose, orange, green, blue and violet; the categories of the calendar and the names in chats too. A colour you chose yourself stays. Settings → Appearance → *Quiet Thunderbird* (on by default) hides the start page, the messages about donations and Thundermail. Start Thunderbird once, then sign out and in (or change the colour) and start it again. Off with Settings → Appearance → *Colour Thunderbird too*; a `userChrome.css` you made yourself is left alone
- **The look for Thunderbird as an add-on**: `glyph-theme --thunderbird-addon glyph.xpi` saves it in your colours, as a backup or for a Thunderbird on another computer (Add-ons and Themes → the wheel → *Install Add-on From File…*)
- **Firefox on a new installation gets the Glyph look again**: newer versions keep their profile in `~/.config/mozilla`; Glyph looks there too (and in `~/.config/thunderbird`)
- **Files: drag files from one window to another**: files dragged out of Files could go to the Desk or another app, but no Files window took them in, also not the other half with SPLIT. Now they go to another window, the other half, or onto a folder in the list; the place they go to lights up. On the same drive they move, to another drive they are copied, with Ctrl held before dragging they are always copied. A name that is already there: keep both, replace (the old one goes to the trash) or cancel. Several selected files go along together
- **Files: more in the side panel**: every drive says how big it is, not only how much is free (`594.9 free of 931.5 GB`), also one that is not mounted yet. Right-click a place or a drive: open, new window, what takes room, mount or eject, and **Properties** — size, used, free, file system and device. **Desk** is in the list too: a click opens it, and a file dropped on it becomes a link
- **Space** (new): what takes the room on your drive, as blocks — the bigger the block, the more room it takes. Things of about the same size lie in straight rows and columns. Go into folders, light up one kind (videos, games, pictures …), see the biggest files, search (Ctrl+F: words, `.iso`, `>1gb`) so only what you look for is left as blocks, and move your own files to the trash, with Undo, or to another drive (copied and compared first). Every drive has a button, also one that is not open yet, and the trash can be looked through, put back and emptied. *Find duplicates…* compares the whole content of your files; you choose which copy stays, the others go to the trash. *Clean-up tips…* lists what you can mostly do without (caches, half and old downloads, installation ISOs); nothing is ticked for you. *What has grown?* compares with an earlier count (remembered on this PC only, the first of each day). *Not touched for long…* lists big files that did not change for 6 months, 1 or 2 years. The system and the settings of your programs can be looked at but not removed there. In Start, in Settings → Storage → *Show as blocks*, and in Files with a right click on a folder: *What takes room here?*
- **Scripts and programs on the Desk run**: a `.sh` (or a program, an AppImage) with *Allow running as a program* ticked opened in the Editor from the Desk. It now asks the same as Files does: Run, Run in Terminal, Open or Cancel (`glyph-files --run FILE`)

- **Glyph first**: the small text in the corner of the boot menu, the start-up screen and the sign-in screen now says `GLYPH · DEBIAN 13` (it said `DEBIAN · GLYPH` and `DEBIAN 13 · LABWC`)
- **The ISO has one installer, Glyph's**: *Start installer* (Debian's own installer, with Debian's look) is gone from the stick's boot menu; *Install Glyph* on the live desktop does it. The stick is a little smaller

## 1.0.31 · Open and save windows, Storage, Startup apps, magnifier, frames, pointers and scroll bars · 2026-12-26

- **Setting up after an update works again**: a line added for the old programs reused a name the rest of `glyph-setup-user` needed, so it stopped halfway ("glyph.conf/theme.conf: No such file"). Only on GitHub's test, before this release
- **Magnifier**: Super+Alt+8 turns it on and off, Super+Alt+plus and minus zoom. Settings → Accessibility → *Magnifier*: a lens around the pointer or the whole screen, and how much it zooms at first
- **Firewall exceptions**: with the firewall on, Settings → Privacy lets known kinds of connections in anyway — sharing folders, Steam Remote Play, KDE Connect, LocalSend, finding printers and devices, SSH
- **Glyph's own Open and Save window for other programs**: Vivaldi, Chrome, Firefox, LibreOffice, Steam and other GTK apps now show a window made of Files — same side bar, sort, previews and colours — with a name box when saving, the kinds of files the program asks for, and a question before replacing a file. Settings → Default apps → *Open and save windows* switches back to the GTK one; if Glyph's window ever fails, the GTK one answers instead
- **Settings → Storage** (new): how full each drive is, what fills your Home (each folder, and the trash, caches, Steam, Flatpak apps …; a click opens it in Files), the trash emptying itself after 7, 30 or 90 days, and buttons to empty the trash, clear previews and remove downloaded update files. A message when the drive of your Home is nearly full
- **Settings → Startup apps** (new): the programs that start when you sign in. Programs that add themselves (Steam, Discord, Vivaldi's "start at login") now really start in Glyph; turn one off (only for Glyph), remove it, or add any program
- **Settings → Sound → Play a sound for**: each system sound on or off — messages, plugging in, unplugging, screenshots, warnings, and (new, off at first) signing in and signing out
- **Files: errors in full, with what to do**: a drive that does not open, a file that cannot be deleted, renamed or copied now shows a window with the whole message and an explanation — a Windows drive not closed fully (Fast Startup) and how to fix it, a drive still in use, a full drive, characters a USB stick does not allow, and more. The status bar only had room for one line
- **Files keeps its sort**: going into a folder and back could leave the list half broken (GTK warnings), so the sort could fall apart; the list is now emptied safely
- **The sign-in screen's on-screen keyboard in Glyph's look**: square keys, IBM Plex Mono, the colours of the sign-in screen
- **The old programs are gone**: Thunar, Mousepad, Ristretto, xarchiver, xfce4-terminal and Blueman, which Glyph replaced with Files, Editor, Viewer, Terminal and Bluetooth, are no longer installed, and `glyph-update` removes them once (also on the handheld). One that another program needs stays, and one you install again yourself in Software stays too. A default-app choice that still pointed to one of them goes back to Glyph's own program; *Open in Thunar* is gone from Files
- **Folders open in Glyph's Files again**: a default-apps list from an older Glyph had no line for folders, so Thunar or Dolphin opened them; `glyph-update` adds it when it is missing (a choice of your own stays)
- **install.sh: no more "cannot stat … vkstyle/glyph/style.qml"**: the on-screen keyboard style it installs was missing from the repository
- **Files: the mouse's back and forward buttons work everywhere** in the window — over the side bar, the path bar and an empty folder too, not only over the file list
- **Scroll bars: eight styles**: Settings → Appearance → *Scroll bar* — Standard (as before), block, line with block, striped, retro with arrows, thick, outline, thin line or dots, chosen on a preview page. In GTK 3 and 4 apps and Glyph's own; the block takes the frame colour when you chose one
- **Light and dark switch fully in open windows**: Settings, Files and Music that were open when the mode changed kept parts of the old GTK theme — a dark strip beside the scroll bar, and light text on light when the window was not active. They now load the new theme as soon as it changes
- **Settings keeps its place**: choosing something lower on a page no longer scrolls the page back to the top
- **Window frames in a colour of your own**: Settings → Appearance → *Frame colour* — Standard (each frame as it was) or cream, tan, amber, olive, green, rose or blue for the frame's main colour (the title bar of 1, 2 and 5; border and title of 3 and 8; border and lines of 4; the border of 6 and 7). The title text stays readable
- **The pointer style you chose stays, and every pointer changes with it**: `glyph-update` made the pointer again in the first style; apps kept the pointers they had loaded (the link hand stayed the Glyph one). Glyph now keeps two copies of the pointer theme and switches between them, so apps and labwc load the new shapes. Settings shows the link hand too

## 1.0.30 · Glyph's own on-screen keyboard · 2026-12-25

- **Glyph's own on-screen keyboard** (glyph-keyboard) in place of wvkbd: QWERTY with `@`, `,` and `.` next to the space bar, `?123` for signs, arrows, Esc, Tab and Ctrl, and `éè` for accents. In your Glyph colour, over the taskbar, which stays where it is; windows and Start end above the keyboard
- **What you type stands above the keys**: the text of the field you are in, also when that field is behind the keyboard; dots in a password field (when the app says it is one)
- The same keyboard in handheld mode and on the touchscreen of a docked handheld. The one from before: `keyboard=wvkbd` in `~/.config/glyph/glyph.conf`
- **Mouse pointer: eight new styles**, chosen on a preview page: Glyph (as before), picture tube (red and blue beside it, lines over it), knight (sword, iron glove, shield), pointing hand (pixel hand, like HyperCard), asteroids (a ship of lines), text adventure (a > prompt and a block cursor), dot (a dot with a ring) and scanline. Settings → Mouse & touchpad → *Pointer style*; the colour you chose still counts

## 1.0.29 · the on-screen keyboard on the desktop, window frames and pointers · 2026-12-25

- **Start fits above the on-screen keyboard**: it gets lower while the keyboard is up, so the top (the apps you find) no longer falls off a small screen; the categories scroll
- **The on-screen keyboard comes by itself in desktop mode too**, not only in handheld mode: on a computer with a touchscreen and no keyboard of its own, in a text field. Not while a real keyboard is connected. In Start it comes when you tap the search box, and goes when Start closes (glyph-osk, now started by glyph-mode)
- **The on-screen keyboard in Glyph's colours** instead of blue
- **Mouse pointer: eight styles**: Settings → Mouse & touchpad → *Pointer style* — Glyph, pixel, hollow, triangle, shadow, block, crosshair or thin, each in the pointer colour you chose, for every pointer shape (text, busy, move, resize …). `glyph-cursors COLOUR SIZE STYLE`
- **The square before a window title sits in the middle**: labwc-glyph (+glyph6) draws it as a small square in the title box, no longer as a "■" in the text (which stood on the baseline, lower than the middle). `glyph-update` brings the new labwc-glyph; sign out and in once
- **Window frames in light mode**: title text and buttons stay readable (terminal stays a black bar; colours for a dark bar no longer land on a light one)
- **Window frames: eight styles**: Settings → Appearance → *Window frame* — Glyph (title bar with lines), flat, dark with amber, double border, amber, terminal, relief or minimal, with buttons to match (coloured squares, only the sign, a line around it, or raised). labwc draws them, so a tab or a real bevel are as close as labwc gets. Apps that draw their own title bar keep the Glyph one
- **File icons: nine styles**: Settings → Appearance → *File icons* — the block of before, or a folded page, a type band, a little Glyph window, drawings per kind, a type stripe, a punch card, terminal `[TYPE]` or a diskette. Folders look like folders, files show their kind in colour (green pictures, rose PDF and office files, blue video, amber music and scripts, olive archives). Files changes at once (`glyph-fileicons`)
- **LibreOffice menus readable**: a hovered item had light text on the light highlight, and its submenu (Paste Special) was dark on dark: the hover colour of the Glyph GTK theme reached every label under the hovered item
- **One popup at a time**: opening Start, the Desk, quick settings, power or the calendar closes the one that was open
- **The network cable in quick settings**: with a cable in, the network tile is *Wired* with the speed (a click connects or disconnects; Wi-Fi on/off behind ›), and a message comes when the cable connects or is pulled out
- **Picture-in-picture stays in front** of the other windows (Vivaldi, Chrome, Firefox)
- **Full-screen games: a click bottom left no longer opens the Desk**: the drop spot over DESK goes away while a window is full screen

## 1.0.28 · minimize and maximize in every title bar · 2026-12-14

- **Apps that draw their own title bar (Lutris and other GTK apps) get minimize and maximize next to close**, like the windows that Glyph frames itself. Before they had only the close button
- **gsettings comes with Glyph** (libglib2.0-bin, dconf-gsettings-backend): without it, the cursor, icon and colour choices for GTK apps were not saved on a system that lacked it (the Retroid Pocket 6 image)

## 1.0.27 · Steam's windows in the right order · 2026-12-13

- **A game's Properties window in Steam stays in front of Steam**: moving the mouse over the main window brought it to the front, over the Properties window you were using. Steam's other windows now stay on top; the main window "Steam" does not, so it can still go behind other programs

## 1.0.26 · updating while docked · 2026-12-13

- **An update while the handheld is docked keeps it docked**: glyph-setup-user put fresh labwc and taskbar settings in place without the dock's lines, labwc read them at once and put everything back on the handheld's own screen while the monitor stayed on. On the Retroid Pocket 6 that froze its screen. Now `glyph-dock reapply` puts the lines back first. Not docked, or on a PC, nothing changes

## 1.0.25 · a handheld that starts docked · 2026-12-13

- **A handheld that starts with the monitor already plugged in no longer freezes its own screen**: glyph-dock turns the monitor off for 20 seconds and on again before docking, as if it was plugged in after the desktop. Left on from the start, the Retroid Pocket 6's screen froze after about a minute (enc35 kickoff timeout). Plugged in later, or on a PC, nothing changes

## 1.0.24 · battery warnings on a handheld, and how loud the system sounds are · 2026-12-13

- **Battery warnings now come on a handheld too**: the battery is found by its kind, not by its name. On the Retroid Pocket 6 it is called "battery" (not BAT0), so the warnings at 15 %, 10 % and 5 % never came and it just went off when empty. Batteries of a mouse or gamepad are left out
- **Settings -> Sound -> How loud: quiet, normal or loud** for the system sounds (messages, warnings, USB sticks, screenshots), your own message sound too. Normal is as before

## 1.0.23 · docked games, and handheld settings that survive an update · 2026-12-13

- **Docked, the monitor is the main screen for X11 programs and games** (Xwayland, xrandr --primary). Before, the handheld's own screen was: Dwarf Fortress made itself 1280x720 on the monitor and the mouse missed its buttons. Undocked, the handheld's screen is the only one again
- **A click from the docked touchpad holds the button 1/20 s**, like a mouse: games that look at the buttons once per frame missed clicks that went down and up at the same instant
- **glyph-setup-user runs the additions in /etc/glyph/setup-user.d** after putting fresh settings in place. The handheld package puts its lines (touch on the built-in screen, power button, Super+L) back there, so after an update the touch screen no longer lands on the monitor's power button until a restart. On a PC the folder is empty: nothing changes

## 1.0.22 · a calmer docked touchpad · 2026-12-13

- **Just putting a finger on the docked touchpad no longer clicks**: a tap now counts only when it is short (under 0.18 s) and the finger hardly moves, like a laptop's touchpad. Clicks you did not mean brought the window under the pointer to the front (Steam over its own Properties window)
- **Dragging starts only once the finger moves**: tap, then put the finger down again and slide. Before, the button went down as soon as the finger touched
- **TAP: ON / OFF on the touchpad**: off, only LEFT and RIGHT click (kept in glyph.conf as dock_tap)

## 1.0.21 · the docked handheld: a big keyboard and touchpad gestures · 2026-12-13

- **Docked, the handheld's screen has two modes, each over the whole screen**: the touchpad (with LEFT, RIGHT and KEYBOARD below it) and a big keyboard (with a strip above it: TOUCHPAD, LEFT, RIGHT). KEYBOARD, TOUCHPAD or Select+Y switch
- **No taskbar on the handheld's screen while docked**: it is on the monitor, and it covered the touchpad's buttons and the keyboard. It comes back when the monitor goes
- **The keyboard in Glyph's colours**, as high as the screen allows
- **Touchpad gestures like on a laptop**: pinch with two fingers to zoom (Ctrl and + or -), tap and then hold to drag, a tap with three fingers is a middle click (paste). Slide, tap, two-finger scroll and the two-finger right click stay

## 1.0.20 · the docked touchpad and the keyboard · 2026-12-13

- **The touchpad stays above the taskbar** (1.0.17 put it lower, and the taskbar came over its buttons after it restarted)
- **KEYS (and Select+Y on a handheld) moves the touchpad up and shows the keyboard below it**, on the handheld's screen; again: the keyboard goes and the touchpad fills the screen

## 1.0.19 · docking blinks once · 2026-12-13

- **Plugging in a monitor makes it blink once, not several times**: the handheld set the screens up in three steps (speed, places, mode), and the monitor set itself up again after each one. Now it is one step
- **The handheld's screen says "Second screen found · one moment"** while it is set up; then the touchpad's help comes

## 1.0.18 · scrolling on the docked touchpad no longer ends the session · 2026-12-13

- **Two-finger scrolling on the docked touchpad could end the whole session** (everything black, the apps gone): the touchpad gave the up/down and the left/right part of one scroll different sources, and labwc stopped on a check in wlroots. Each scroll direction is now sent on its own, with its source

## 1.0.17 · the keyboard on the docked touchpad · 2026-12-13

- **KEYS on the docked touchpad starts the on-screen keyboard**: it could only show or hide one that already ran, so it did nothing
- **The on-screen keyboard comes above the touchpad**, on the handheld's screen, so you type on it with your fingers (it was under the touchpad: seen only after unplugging)

## 1.0.16 · a docked handheld screen at 60 Hz · 2026-12-12

- **Docked, the handheld's own screen runs at 60 Hz** (it only shows the touchpad) and goes back to its own speed when the monitor goes. With a 2560×1440 monitor and the RP6's 120 Hz screen together, the RP6's screen stopped after about 25 minutes (noise, a restart needed); half the work for the display chip should prevent it

## 1.0.15 · docking, the pointer and the desk on the big screen · 2026-12-12

- **Docked, the touchpad keeps the pointer on the big screen**: a touch on the handheld's screen moved the pointer to that screen, under the touchpad. The touchpad now keeps its own place on the big screen and puts the pointer there (absolute moves), also before every click and scroll
- **A screen plugged in later gets its background and the clock**: the desk was only made for the screens there at sign-in

## 1.0.14 · a docked handheld keeps the pointer on the big screen · 2026-12-12

- **Docked (a second screen, the handheld as touchpad): the pointer stays on the big screen.** The built-in screen stood right next to it, so the pointer slid onto it, under the touchpad, where you could not see it, and Start opened there. Now the big screen is at 0,0 and the built-in screen far away from it: the pointer stops at the edge, and Start, menus and windows open on the big screen

## 1.0.13 · the volume bar is back · 2026-12-12

- **The bar for volume and brightness shows again**: 1.0.11 used the translation function `_` in a part of the bar where `_` was also the name of a loop counter, so the bar stopped before it showed (on the pc and the handheld)

## 1.0.12 · Vivaldi on ARM · 2026-12-12

- **Vivaldi installs on ARM too** (a Glyph handheld, a Raspberry Pi): Software added Vivaldi's package source for amd64 only, so on an arm64 machine the install stopped and the source stayed behind. It now uses the machine's own architecture (Vivaldi has packages for amd64 and arm64); `glyph-update` puts an existing amd64 source on an arm64 machine right

## 1.0.11 · the volume bar keeps its size · 2026-12-12

- **The bar for volume and brightness no longer jumps**: it took the size of its text, and the first time it showed it opened at one size and then jumped to a narrower one. It now has one size for every title and value in your language (also *muted* and brightness), and it never gets smaller while it runs

## 1.0.10 · Super+1 … 4 for the workspaces · 2026-12-10

- **Super+1 … 4 go to a workspace**, with one hand; **Super+Shift+1 … 4** take the window along. Ctrl+Alt+1 … 4 still work. Super alone still opens Start. Comes with `glyph-update` (it puts in the new labwc settings)

## 1.0.9 · the background stays · 2026-12-10

- **The background stays when you switch workspaces quickly**: with workspaces in their own colour, every switch started the background again, and a second switch while it was still starting ended it: the background was gone (and a tap on the empty desktop opened labwc's menu). The background now just takes the new colours, without starting again, and a reload while it starts can no longer end it

## 1.0.8 · Super+G in the shortcuts · 2026-12-10

- **Super+G in the list of shortcuts**: on a Glyph handheld Super+G opens Arcade (the games); *These shortcuts* (Super+/) and the help now show it. Only when Arcade is installed

## 1.0.7 · softer messages and the start-up screen · 2026-12-09

- **A softer sound for messages that ask for it**: a message sent with `notify-send -c glyph.quiet` plays the message sound at 40 %. Glyph handheld uses it for *The screen did not start right*. Do not disturb, Quiet while gaming and the message sound off in Settings still keep it silent. `glyph-sound … --quiet` does the same by hand
- **The start-up screen says Shutting down … or Restarting …**: when the computer shuts down or restarts, Plymouth shows the same screen, and it said *Starting …*. It now follows Plymouth's mode. Comes with the next `extras/boot/install-boot.sh plymouth`

## 1.0.6 · the Glyph ISO and the Desk · 2026-12-09

- **Start: arrows Left and Right change the category**: Right goes to the category below (Games → Graphics …), Left to the one above, so the whole Start menu works with arrow keys or the D-pad of a handheld. While you type a search they move in the search box as before
- **Sign-in screen: the on-screen keyboard only when you want it**: SDDM popped up Qt's virtual keyboard (KDE brings it) at every click in the password box, also with a real keyboard. Glyph's sign-in screen now has a **KEYBOARD** button at the bottom left: press it for the keyboard (a tablet), press again to hide it; the box moves up while it shows. Without Qt's virtual keyboard installed the button stays away. `glyph-update` puts the new sign-in screen in when Glyph's sign-in look is on
- **STARTING … goes away for GParted too**: the yellow bar waited for a window called *gparted*, but GParted's window is *gpartedbin*, so it stayed for 30 seconds. It now also goes for a window whose name starts with the app's name, and when a password prompt comes (it sat over the prompt)
- **GParted comes with Glyph**: partitioning and formatting a disk (Start → Partitions). The *Partitions (GParted)…* button in Disks now shows up: it looked for GParted only in your own PATH, and GParted lives in /usr/sbin
- **GParted opens again** (Start → Partitions, or `sudo gparted`): XWayland, which shows X11 apps, now stays on like in KDE, and root may show its windows there. Before, XWayland stopped when the last X11 app closed, and GParted stayed at *Starting Partitions …*
- **One taskbar after a night with the screen off**: when a screen goes away and comes back (turned off, plugged in again) waybar sometimes kept the old bar and added a new one, so there were two or three taskbars on top of each other. Now the taskbar starts afresh when the screens change
- **Quiet while gaming**: while a game runs (Steam, Proton/Wine, an emulator) no pop-ups and no message sound, like Windows; when the game ends they come back. Messages still go to the list under the clock, and urgent ones (a battery that runs out) still show. Your own *Do not disturb* is left as it was. Turn it off in Settings → Notifications → *Quiet while gaming*
- **No lock during a game**: while a game runs (Steam, Proton/Wine, an emulator) the screen does not lock, turn off or go to sleep, also when you play with a game pad (Wayland does not see that as input). When the game ends the timers start again
- **Power & lock: screen off, sleep, lid and power button**: next to locking, Settings now sets when the screen turns off (default 10 min), when the computer goes to sleep (plugged in: never by default, so downloads go on; on battery: 15 min), what closing the lid does (laptops) and what the power button does (shut down, sleep, ask with the power menu, nothing). A video or game that is playing keeps the screen on
- **Menus light up as a whole row**: hovering a menu item lights the full row; before, in Terminal (and other menus) only a block behind each text lit up. Terminal, Editor and Viewer menus now light up like the rest of Glyph
- **Back and up in Files**: going back (‹) or up (↑) brings you to where you were in that folder, with the folder you came out of selected and in view; a folder you open starts at the top
- **An unpacked folder has today's date**: the folder an archive is unpacked into is dated now (it kept the date from inside the archive, so it was not at the top); the files in it keep their own dates
- **Sorting in Files**: sorting by MODIFIED puts folders and files together by date, so what you made today (also the folder a zip was unpacked into) is at the top; with the other columns folders stay on top also when sorting down (they went to the bottom)
- **Extract to… in Glyph style**: choosing where to unpack now uses Files itself (side bar, letter tiles, sort) instead of the GTK folder chooser; pick a folder or go into it, then *Extract here*
- **Files shows when hidden files are on**: the status bar says *hidden files shown* while they are, and a short message when you switch it with Ctrl+H (or ··· → Show hidden files)
- **Files remembers how you left it**: the sort (column and up/down), LIST or GRID, hidden files, the side bar, and the window size (or maximized)
- **Windows come back at their size**: Viewer, Music, Monitor, Software, Help, Disks, Bluetooth and Wi-Fi open at the size you left them (`~/.config/glyph/windows.conf`); also kept when you log out with them open
- **Mount button in Files**: a drive that is not mounted has a ▲ button next to it in the side bar (next to a mounted one stays ⏏ to eject); clicking the name still mounts and opens it too
- **One taskbar**: at login autostart and the dock could both start the taskbar at the same moment, giving two taskbars on top of each other; now only one starts (and a second one is closed)
- **Run scripts from Files**: Properties has *Allow running as a program* for a file. A script that may run (a `.sh` with `#!`) asks on opening: *Run in Terminal* (you see what it does), *Run*, or *Open* to edit it; the right-click menu has *Run in Terminal* and *Run* too
- **STARTING ...** when you open an app from Start: an amber note above the taskbar until its window is there, and a second click on a slow app does not start it twice (glyph-launching)
- **Night light without gamma control** (Qualcomm handhelds): when wlsunset cannot change the screen's colours, a warm see-through layer takes over (glyph-tint)
- Brightness goes straight to the backlight when the user may write it (no logind needed); quick settings find a handheld's battery (type Battery, not only BAT0)
- **The keyboard comes by itself** (handheld mode): tap a text field and the on-screen keyboard (wvkbd) comes up; leave it and it goes (glyph-osk, the input method)
- **A second screen, like DeX** (Settings → Display → *Second screen: this screen as touchpad*): plug in a screen and Glyph goes there as a desktop, every window with it; the handheld's own screen becomes a touchpad (slide, tap, two fingers scroll, LEFT / RIGHT / KEYS). Unplug it and handheld mode comes back (glyph-dock, labwc-glyph 0.8.3-1+glyph5)
- **A PIN on the lock screen** (Settings → Power & lock → *Set a PIN*): a keypad you tap, or work with the D-pad and Enter; five wrong PINs and you wait 30 seconds. It is a window over everything, not the compositor's lock: it keeps out someone who picks up your handheld, the password lock stays the stronger one
- **Handheld mode** (first version): Settings → Display → *Handheld mode*, `glyph-mode handheld`, or Select + X on a handheld. Every app fills the screen without a titlebar; a status line at the top (tap: quick settings) and BACK, HOME and KEYS at the bottom; a start screen with every app in big tiles (tap, or arrows + Enter). Swipe from the bottom up: start screen; from the top down: quick settings (Wi-Fi, Bluetooth, quiet, power mode, turn the screen, keyboard, desktop, brightness, volume); from the left: back; from the right: the next app. *DESKTOP* in quick settings goes back to the taskbar and windows. Needs labwc-glyph 0.8.3-1+glyph4
- **Your folders are there from the start**: Documents, Downloads, Music, Pictures and Videos are made at the first sign-in (xdg-user-dirs), also where nothing else made them
- **Lock without a password, if you like**: Settings → Power & lock → *Ask for the password*. Off: the screen never locks (also not before sleep). For a handheld without a keyboard
- **Your folders in Start**: a new category *Glyph* at the top of the start menu (above Favorites, with a line under it) lists Home, Downloads, Documents, Pictures, Music and Videos; Start opens on it. Click one and Files opens there. Search finds them too (type *down*), and you can drag one onto the Desk
- **Notifications stack neatly**: pop-ups now sit close together (8 px apart) instead of with a big gap between them when they are at the bottom; at the bottom they start right above the taskbar
- **Files stays still during a download**: a file that grows (a download) or changes only updates its own size and date; only new, removed or renamed files read the folder again, and then the view keeps its scroll position
- **Striped title bars on ARM too**: labwc-glyph is now also built for arm64 (ARM handhelds such as the Retroid Pocket 6), next to amd64. install.sh picks the right one by itself
- **Settings is easier to read**: every part of a page (Layout, Scale, Firewall …) is in its own frame with a line under its heading, like the quick settings. Click a heading to fold the frame (▸) or open it (▾); a folded frame shows what is chosen (*SCALE ▸ 100%*). Long pages open with only the first frames open, and Glyph remembers what you open or fold. A real scroll bar on the right; the mouse wheel scrolls the page and no longer moves a slider or list you happen to be over
- **Arrange your screens** (Settings → Display): your screens as blocks you drag to where they stand (they snap against each other); per screen the resolution and refresh rate, the scale, turned, on or off. *Apply* gives you 15 seconds to keep it, otherwise everything goes back by itself. Glyph puts it all back at every sign-in (glyph-screens); wdisplays is not needed anymore
- **Choose your own shortcuts** (Settings → Keyboard): *Change…* next to Terminal, Files, Desk, Help, lock, screenshots and more, then press the new keys; *Glyph's keys* puts them back. Your choices stay after a Glyph update (glyph-keys)
- **Restore points in the Glyph look** (Settings → Updates): the list of restore points with *Go back to this* and *Delete*, *Make a restore point now* without a terminal, and a message when it is ready; Timeshift's own window is no longer needed
- **Back-up of your own files** (Settings → Backup): choose a USB drive or another disk, *Back up now*, or every day by itself (a USB drive: when you plug it in, it is mounted and copied). Your home folder goes to "Glyph backup - you" there; caches, the trash and big game folders stay out; files you deleted at home stay in the back-up. A message when it is ready. Restore: open it in Files and copy back
- **Previews in Files**: in GRID, pictures and videos show a small preview instead of a letter (made once, kept in the standard thumbnail cache). Off: ··· → *Previews of pictures in GRID*. GRID also uses the big letter tiles right away after opening a folder
- **Updates on the taskbar**: Debian now fetches its package lists by itself every day, so the ● number on the SETTINGS button is right; a **new Glyph** on GitHub counts too, with its own message (*Update Glyph* opens Settings → Updates)
- **Video (mpv) in Glyph's colours**: the control bar at the bottom, the progress bar in your second colour and the on-screen text in IBM Plex Mono; it follows the look. Your own ~/.config/mpv/mpv.conf lines still win
- **Firewall** switch in Settings → Privacy (ufw, now installed with Glyph): blocks what other computers start towards this PC; what you start yourself works as before
- **Glyph Editor** (instead of Mousepad): tabs, the Glyph colours for code and config files, find (Ctrl+F) and replace (Ctrl+H), go to line (Ctrl+G), comment lines (Ctrl+/), line numbers, wrapping, tab width and text size. System files (/etc) are saved with your password; a file changed outside the editor is loaded again. It opens text files from Files; Mousepad stays for now
- **Glyph Help** (Super+F1, Start → Help, Settings → About): a handbook without internet, in English and Dutch: getting started, workspaces, the Desk, Files, Terminal, Viewer, screenshots, the look, sound and Bluetooth, updates and restore points, all keyboard shortcuts, and what to do when something goes wrong. Type to search
- **Restore points** (Settings → Updates, with Timeshift, now installed with Glyph): *Make a restore point now* before a big update, *Go back to a restore point* when something broke, and optionally a restore point before every Glyph update. Your own files are not touched
- Settings: an ON/OFF switch can be flipped back again without leaving the page
- **Volume per app and the microphone** in Settings → Sound (no Pavucontrol needed): every app that plays sound gets its own slider, a mute button and the choice of speakers, headphones or HDMI; the microphone has its own slider and mute, and shows which app uses it. *Volume per app…* in the sound panel opens it
- **Bluetooth pairing without Blueman**: Glyph has its own pairing helper. When a device shows a code, asks for a PIN, or a phone wants to pair with this PC, a small Glyph window asks you ("Does JBL Flip 6 show this code?"). Pair in Settings → Bluetooth now works with keyboards and phones that need a code too
- **fuzzel is gone**: it was only a spare start and power menu; Glyph's own are always used
- **Folder colours** in Files: Documents, Downloads, Music, Pictures and Videos each have their own retro colour (blue, green, rose, amber, plum), in the list and the side panel. Right-click any folder → **Colour…** for one of nine colours. The standard colours, or none at all: Settings → Appearance → Folder colours
- **Screenshots** go into Pictures/Screenshots (not loose in your home folder), and that folder is emptied at every start; move one elsewhere to keep it, or choose *Keep them* in Settings → Privacy
- **Glyph Viewer** for pictures (instead of Ristretto): ← → through the pictures of the folder, a row of small pictures to click (closed at first, so not everyone sees your whole folder: ▦ or T opens it, and Glyph remembers), zoom with + − or Ctrl+scroll (0 fit, 1 real size), drag to move around, full screen with F or a double-click. **R** turns a photo and saves it (JPEG without losing quality). Right-click: open with…, copy, set as background, put on the Desk, to the trash (with **Undo**), properties. It follows the Glyph colours; transparent pictures on a quiet checkerboard; moving GIFs move
- **Archives in Files** (instead of Xarchiver): double-click a zip, 7z, rar or tar and Files shows what is inside, like a folder (read-only, with an *ARCHIVE* bar). **EXTRACT HERE** puts it next to the archive (one folder inside stays one folder, otherwise a new folder with the archive's name), **EXTRACT TO…** where you choose; take out only what you select with right-click → *Extract to…*. Right-click files or folders → **Compress as zip**. Archives with a password ask for it. Zip files from the browser open in Files too. Default apps for pictures and archives: Settings → Default apps
- **Glyph Terminal**: Glyph's own terminal (on VTE, the engine of xfce4-terminal). Tabs (the tab shows the folder, or the program that runs with a green dot), **split in two** (◫ or Ctrl+Shift+E), search (Ctrl+Shift+F), text size with Ctrl+plus/minus or Ctrl+scroll. **Ctrl+click** a web address to open it, or a folder or file to open it in Files. **Drag files** from Files into it and their paths are typed for you, with quotes around spaces. Right-click: copy, paste, open this folder in Files, put it on the Desk. It follows the Glyph colours live, also the colour of each workspace; no beep, the tab flashes instead. It asks before closing when something still runs, opens your tabs of last time, and sends a message when a long command (10 s or more) is done while you are in another window. **Super+Enter** opens it, in the folder of Files when Files is in front. Settings → Default apps: text size, cursor and the rest. xfce4-terminal stays installed for now and can be chosen there
- **The Desk**: DESK next to START (or Super+D) opens your links for this workspace: apps, folders, files and web addresses, under each other in groups you make (+ group; a group goes away when it is empty). Drag a folder or file from Files, or a link from the browser, onto the open Desk and it becomes a link; the original stays where it is. Drag rows (or a whole group by its title) to change the order. Right-click: change, move to another workspace, remove. A link whose folder or file is gone shows *not found*. Every workspace has its own Desk; the button's text (DESK, D or an icon) and whether it shows: Settings → Taskbar
- **Drop on DESK**: drag a folder, file, app or link onto the DESK button on the taskbar, without opening the Desk: DESK turns orange while you hold it there, gets a ✓, and a small message says what was added, with **Undo**. It goes at the top of this workspace's Desk. Drag from Files and Start works (Start also has right-click → Add to Desk)
- **Glyph on a USB stick** (release glyph-iso): a live Debian 13 that starts straight into Glyph, with **Install Glyph** (Calamares in the Glyph look). Glyph's GRUB menu, start-up screen and sign-in screen come along. Built and tested in QEMU on every new version: boot (BIOS and UEFI), install onto a blank disk, sign in
- **Files**: double-clicking a program (an AppImage …) asks *Run this program?* and starts it; 32-bit programs get a clear message. AppImages need libfuse2, now installed with Glyph
- **Disk, USB stick, CD and eject icons** in Glyph's style, in file dialogs too (no more clouds)
- **Password window**: always small; long texts go over several lines and the command is under Details (mate-polkit instead of lxpolkit)
- **Welcome** says the right thing on the stick, next to another desktop, or with Glyph alone
- On the stick the screen does not lock by itself
- Someone new to Glyph gets **a colour per workspace** (1 tan, 2 green, 3 blue, 4 rose), on the stick too; change it in Settings → Taskbar
- The **stick's boot menu** in Glyph's look (no Debian helmet)
- **File dialogs** (Open, Save, Select folder in any app): Backspace goes one folder up

## 1.0.5 · Glyph as a Debian package · 2026-11-27

- **glyph-desktop .deb**: all of Glyph in one Debian package, built and tested on GitHub (release "glyph-desktop"). It installs to /usr like every Debian package; each person gets their own settings at their first Glyph sign-in. This is the base for the Glyph ISO
- **glyph-update** also updates a package install: it takes the newest glyph-desktop from GitHub
- Glyph's programs find their parts both in /usr (package) and /usr/local (./install.sh)

## 1.0.4 · sounds, pop-up size, window buttons · 2026-11-27

- **System sounds** (Settings → Sound): three styles made by Glyph (*Glyph · beeps*, *Soft*, *Chime*) or *Off*; picking one plays it. And **your own message sound**: choose a sound file (wav, ogg, flac, mp3)
- **Pop-up size** (Settings → Notifications): small, normal, large or extra large; a test pop-up shows the new size
- **Start menu**: no power button anymore (POWER on the taskbar does that)
- **Apps with their own title bar** (Lutris …): square window buttons in Glyph's colours, like the other windows, instead of round ones

## 1.0.3 · 2026-11-23

- Taskbar: the ▦ open windows block has its left edge again right after signing in (it was cut off while the tray was still empty)

## 1.0.2 · a small password box, details in a terminal · 2026-11-22

- **The password box is small again**: Software, Welcome and the Glyph apps from GitHub install through Glyph's own little helper (`/usr/local/lib/glyph/glyph-apt`), so the box says *"Glyph wants to install, remove or update programs."* instead of the whole apt command. The password is remembered for a few minutes, so several steps ask once
- **Software → SHOW DETAILS**: a terminal with what apt is doing, live. Closing it does not stop anything
- The helper only accepts real package names, so nothing else can be run through it

## 1.0.1 · code review · 2026-11-22

A full review of the code, looking for things that go wrong without crashing.

- **More people on one computer**: someone else signing in to Glyph gets it set up by itself (`glyph-setup-user`, no install.sh, no password). Locking, the background, the night light and the taskbar helpers only look at your own programs, so another user's lock screen or apps no longer get in the way
- **Signing out**: Glyph's background helpers stop with the session. Before, "show in folder" in KDE could still open Glyph Files after you had used Glyph
- **Files**: a folder can no longer be pasted into itself (that copied forever and filled the disk); a link is copied as a link; Delete inside the trash asks and deletes for good
- **Software**: before removing an app, Glyph checks what apt would remove with it and asks when that is more than the app; updates keep your own changes to system settings files
- **Disks**: Eject closes every open part of the drive first (before, Eject failed while the drive was open); the window no longer freezes while the password box is open
- **Calculator**: a huge sum (9^9^9) no longer freezes it; it says "too big"
- **Terminal**: the warning before pasting several lines is back on
- **Clipboard history**: pasting no longer goes through a shell
- Battery warnings use the charge of all batteries together (laptops with two); the volume bar reacts at once; notifications, the volume bar and screenshots speak your language
- uninstall.sh also removes the Flatpak copy of the Glyph look

## 1.0.0 · Glyph 1.0 · 2026-11-22

The first full version: everything from the six steps is built, tested on a clean Debian 13 and in daily use.

- **Lock screen is private**: no music or video title (a YouTube title, for example) on the lock screen anymore. Want it back? Settings → Power & lock → Show music on the lock screen
- **Open windows ▦**: sorted per workspace, every letter tile in the colour of its workspace, with the app names from the taskbar
- **Clean install fixed**: install.sh switches on Debian's "contrib" section for IBM Plex, and no longer stops at the mouse pointer step on a fresh account
- Files and the start menu keep readable names when they are not in front
- Tidy-up: unused code removed, every Python file checked, every Settings page and app opened in a test without errors, shell scripts checked with shellcheck; uninstall.sh also removes /usr/local/lib/glyph and /usr/local/share/glyph
- README: real screenshots, made on GitHub after a clean install (Actions → screenshots)

## 0.9.9 · 2026-11-22

- Quick settings: the Now playing card sits at the bottom, just above volume and brightness

## 0.9.8 · readable light mode · 2026-11-22

- Light mode: windows without focus keep dark, readable text (GTK greyed it out far too much); for every system colour
- System colour with workspace colours on: the colour you pick is for the workspace you are on (it seemed to do nothing before)
- Shadows a bit stronger in light mode

## 0.9.7 · round Start, a bar without a gap · 2026-11-22

- Rounded corners: the start menu and the panels are round at the bottom too, with room for their shadow
- The taskbar takes a height that fits a fractional screen scale (125 %, 150 %), so no 1 px gap under it

## 0.9.6 · the taskbar follows the corners · 2026-11-22

- Rounded corners everywhere: the taskbar floats a little above the edge with round corners, every taskbar button follows the shape, and so do pop-up notifications and the lock screen

## 0.9.5 · corner shapes · 2026-11-22

- Window corners: Square, Rounded or Round ends (pill-shaped buttons and fields), plus the slider for how round

## 0.9.4 · corners on a slider · 2026-11-22

- Settings → Appearance → Window corners is a slider now: 0 (square) to 16 px, for windows, panels, buttons, tiles and cards

## 0.9.3 · layered panels, no icons · 2026-11-22

- Panels in layers like Start and Files: a lighter back, darker framed tiles and lists on it; the 0.9.2 colours are gone again
- Quick settings without icons: tiles are text only, the sliders have VOL / MUTE / LIGHT buttons, the footer is Settings · Lock · Power

## 0.9.2 · more colour · 2026-11-22

- Quick settings in more colours, like the prototype: every tile its own colour (Wi-Fi and Bluetooth blue, Do not disturb rose, Night light amber, power profile green / amber / rose), volume amber, brightness yellow, Lock blue, Power amber, the battery green / amber / rose, the sound device in use green
- Icons that an icon theme does not have (the Lock and Power squares) fall back to a look-alike

## 0.9.1 · Glyph in your language · 2026-11-22

- **Languages**: Settings → Language & region → GLYPH LANGUAGE. English stays the default; Dutch (Nederlands) comes with Glyph
- A language is one text file: `English text = translation`, one per line. Glyph's own files are in /usr/local/share/glyph/lang; your own lines go in ~/.config/glyph/lang/<code>.txt and win. Anything missing stays English
- Every Glyph app, the panels, the start menu and the desktop clock follow the chosen language

## 0.9.0 · the whole design, and more · 2026-11-22

**New apps**
- **System monitor** (Ctrl+Shift+Esc): processes with letter tiles (filled for apps with a window), sort, filter, My apps, End task / Kill; resources with CPU per core, memory, network and disk graphs; an htop-like CORES strip
- **Software**: apps by category (Browsers, Mail, Editing, Music & video, Backup, Games, Glyph) from Debian, Flathub, vivaldi.com and GitHub (Emu Vault, DBash); every app in Start with Open / Hide / Remove; updates with Update all; CORE apps marked
- **Disks**, **Calculator**, **Screenshot** window (screen or area, with a wait), **Welcome** at the first start (look, Wi-Fi, apps), **About**

**Taskbar and panels**
- Every open app of every workspace on the taskbar, its letter tile in the colour of its workspace; click goes there (labwc-glyph 3 + glyph-tasks)
- Workspace colours: each workspace its own colour, for the whole desktop
- ▦ N open windows panel, ♪ music button with Now playing, update count (● N) on SETTINGS
- Quick settings redesigned: tiles with icons, one list of details (one open at a time), sound output and microphone choice, Now playing card, sliders at the bottom
- Start menu and panels close when you click next to them; Start search also finds Settings pages and recent files
- Super+V clipboard history, Super+/ all shortcuts

**Settings**
- New pages: Taskbar, Notifications, Disks, Printers, Mobile network, Users (standard user or administrator), Language & region, Privacy, Default apps, Accessibility
- Appearance: shadows, window corners, text size, start menu size, scanlines; Mouse: pointer colour and size, left-handed; Display: night light

**Under the hood**
- Lock screen like the design (gtklock); notifications start reliably (glyph-notifyd)
- Log out, restart and shut down close apps politely first, so unsaved work can be saved
- USB sounds with Open, low battery warnings and sleep at 5 %
- Hard window shadows and a taskbar per workspace in labwc-glyph; Glyph's own Glyph pointer theme
- "Show in folder" from browsers opens Glyph Files; colour changes no longer close apps
- Glyph no longer changes LibreOffice

## 0.5.0 · own Files and Music · 2026-11-21

- **Files** (glyph-files): the file manager from the design: SIDE, back/forward/up, path, search, LIST/GRID, places, devices with eject, network, trash, copy/cut/paste, rename, new folder, terminal here. Opens folders in the Glyph session; Thunar stays for advanced work
- **Music** (glyph-music): the player from the design with a real 10-band equalizer, preamp, curve and presets, playlist, shuffle and repeat
- **Quick settings**: every section folds open and shut; volume at the bottom
- START as an amber frame and the bottom-left corner mark, as in the design

## 0.4.0 · closer to the design · 2026-11-21

- Own **start menu** (glyph-start): categories, letter tiles, favourites, search, power; KDE helper apps hidden
- Own **desktop** (glyph-desk): scan lines, corner marks, big clock with date, uptime, battery, power and network
- **Taskbar** as in the design: filled START, lit workspace, windows with letter tile and short name
- **Title bars** with fine stripes and the boxed "■ TITLE", via labwc-glyph (Debian's labwc with a small patch)

## 0.3.0 · steps 4, 5 and 6 · 2026-11-21

- **Quick settings** (SETTINGS ▴ on the taskbar): Wi-Fi with a network list and password, Bluetooth, mobile data, airplane mode, do not disturb, night light, volume, brightness, power profile, battery and USB drives (open, mount, eject)
- **Calendar** (click the clock): month view, today, and your recent notifications
- **Settings window**: Appearance, Background, Display (scale), Sound, Keyboard, Mouse & touchpad, Power & lock, Network, Bluetooth, Date & time, Updates, About
- **Apps in the Glyph look**: a GTK 3 and 4 theme (Files, text editor, most apps), Qt colours via qt6ct, terminal colours, an editor colour scheme, and Firefox and Vivaldi in your colours. All of it only in the Glyph session, so KDE keeps its own look
- **Start-up look** (optional, `extras/boot/install-boot.sh`): GRUB menu, Plymouth start-up screen and an SDDM sign-in screen, in your colours, with `--remove` to undo
- Background picture or colour, lock time and screen scale are kept between sessions
- Password prompts for system changes (lxpolkit)

## 0.2.0 · steps 2 and 3 · 2026-11-21

- **Taskbar** (waybar) at the bottom: ▸ START, workspaces 1–4, open windows as text, volume, network, battery, clock and POWER
- **Start menu** (fuzzel): tap Super or press Ctrl+Space, type to search, no icons
- **Power menu**: Lock, Log out, Restart, Shut down, Suspend, with a check before log out, restart and shut down
- **Notifications** (mako) at the top right, urgent ones with a rose border
- **Lock screen** (swaylock): Ctrl+Alt+L, and on its own after 5 minutes and before sleep
- **Screenshots**: Print for the whole screen, Shift+Print or Ctrl+Alt+P for an area, saved in Pictures
- glyph-theme now also colours the taskbar, menus, notifications and lock screen

## 0.1.0 · step 1 · 2026-11-21

- Glyph as an extra session next to KDE, GNOME or XFCE (`install.sh`, `uninstall.sh`)
- labwc with the Glyph look: coloured title bars, square **_ □ ×** buttons, IBM Plex Mono, no window icons
- Snapping to the left, right and top, with an amber preview
- Four workspaces, keyboard shortcuts with Super and with Ctrl+Alt
- Right-click menu on the desktop, with Look (Dark, OLED, Light and the system colours)
- `glyph-theme`: one settings file for the whole look, applied at once
- `glyph-update`: update from GitHub
