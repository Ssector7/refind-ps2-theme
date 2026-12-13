# rEFInd PS2 Theme

A [rEFInd](https://www.rodsbooks.com/refind/) theme inspired by the PlayStation 2
Browser menu: dark cobalt/purple haze, CD/DVD discs as icons, cyan selection glow.
Target resolution: 1920x1080.

## Install

Requires rEFInd and a mounted ESP (default `/boot/efi`).

```bash
sudo ./install.sh
# ESP mounted elsewhere:
sudo ESP=/boot ./install.sh
```

The script copies the theme to `EFI/refind/themes/ps2/` and appends
`include themes/ps2/theme.conf` to `refind.conf` (with a backup, no duplicates).

Manual install: copy `theme.conf`, `background.png` and `icons/` to
`EFI/refind/themes/ps2/` and add `include themes/ps2/theme.conf` to `refind.conf`.

## Customize

- **Resolution:** change `resolution` in `theme.conf`.
- **Icon sizes:** `big_icon_size` (256) and `small_icon_size` (64). If you change the
  big size, resize `selection_big.png` to about 1.1x.
- **Timeout:** `timeout` in `theme.conf` (seconds, `-1` waits forever).
- **Hidden UI:** `hideui` (e.g. add `label` to hide the OS name).
- **New OS:** add `os_<name>.png` (256x256) to `icons/`; `os_unknown.png` is the fallback.
- **Logos:** Ubuntu and Windows logos are white, ~48 px, centered at (128, 44) on their discs.
- **Background text:** "Browser" and the `Enter` / `Esc` hints are part of `background.png`.
