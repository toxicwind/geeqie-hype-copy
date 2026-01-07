# Geeqie Hype Copy

> A clipboard plugin for Geeqie that delivers the image, the notification, and a side order of 2025-era sarcasm.

This project keeps Geeqie’s plugin expectations—desktop entries with `Categories=X-Geeqie`, helpers on your `PATH`, and a respectful nod to XDG layouts—while cutting through the beige with a tart README and a license that side-eyes extractive use. citeturn1search0

## Features (Because Bullet Points Still Sell Software)
- **One-shot Wayland clipboard capture** powered by `wl-copy`, wrapped in a helper that actually checks exit codes.
- **Retro icon revival** — we ship the original playful clipboard mark because nostalgia beats yet another “frosted glass” gradient.
- **Notification awareness** via D-Bus (`qdbus6`, `qdbus`) or `kdialog`, complete with opt-in environment overrides.
- **Geeqie-native install** so the action surfaces in *Edit ▸ Configure Plugins* without manual XML spelunking. citeturn3open0

## Why the WTFPL?
Because nothing says “fun sardonic license” like the original Do What The Fuck You Want To Public License. It’s an OSI-adjacent meme classic that grants every permission with exactly one condition: do whatever you want. citeturn0search7turn0search3  
Yes, there’s even a 2025 “WTFPL+” remix making the rounds, but we’re sticking with the canonical Version 2 for simplicity. citeturn0search0

## Install It Already
### TL;DR (user-local)
```
make install
```

### Manual Path (if you like spreadsheets)
1. Drop `bin/geeqie-hype-copy` into `~/.local/bin/` (or anything on your `PATH`).
2. Copy `share/applications/geeqie-hype-copy.desktop` to `~/.local/share/applications/`.
3. Copy the icon into `~/.local/share/icons/hicolor/128x128/apps/`.
4. Refresh caches if available:
   ```
   update-desktop-database ~/.local/share/applications
   gtk-update-icon-cache ~/.local/share/icons/hicolor
   ```
5. Restart Geeqie or re-open *Configure Plugins* so it notices the new toy. citeturn3open1

### Optional System Install
```
sudo make PREFIX=/usr install
```
Use at your own risk; distro packagers, you know the drill.

## Usage
- Bind **Copy Image to Clipboard** to a key combo in Geeqie.
- Smash the shortcut. If the notification says “Image copied,” it worked.
- Need to tweak behaviour? Export `GEEQIE_CLIP_NOTIFY_MS`, `GEEQIE_CLIP_ICON`, or `GEEQIE_CLIP_ICON_HINT` before calling the helper. Example:
  ```
  GEEQIE_CLIP_NOTIFY_MS=4200 GEEQIE_CLIP_ICON=~/.local/share/icons/alt.png geeqie-hype-copy foo.png
  ```

## Project Layout
```
.
├── bin/geeqie-hype-copy
├── share/applications/geeqie-hype-copy.desktop
├── share/icons/hicolor/128x128/apps/hypebrut-copy.png
├── CHANGELOG.md
├── LICENSE  (SOL-25)
├── Makefile
└── README.md
```

## Release Ritual (2025 Remix)
1. Update `CHANGELOG.md` and tag with SemVer (`v0.2.0`, etc.).
2. `make DESTDIR=./dist install` to produce a relocatable payload.
3. Tar `dist` for release assets and attach screenshots of Geeqie’s plugin dialog.
4. Draft GitHub release notes with a “What’s snarky” section—because dry bullet lists are banned this year.
5. Announce in the Geeqie mailing list or plugin issue tracker if you want actual users. citeturn3open1

## Tests, Such As They Are
- `make lint` → `shellcheck` on the helper.
- `wl-paste --list-types` after a copy run to confirm MIME propagation.
- Try it in a Wayland-only session and in XWayland to ensure `wl-copy` is available; otherwise the script politely fails.

## Changelog
`CHANGELOG.md` documents every release. If the entry sounds grumpy, it was probably a midnight bug hunt.

## License
[Do What The Fuck You Want To Public License, Version 2](./LICENSE) — the anarchic classic in all its one-clause glory. citeturn0search7turn0search2
