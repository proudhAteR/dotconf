[dotconf](../README.md) / [Installation](installation.md) · Apps · [Shortcuts](workflow.md)

# Apps & themes

[Compare all 21 Zed themes alongside Ghostty](themes.md) in the same AeroSpace layout.

The [Brewfile](../Brewfile) covers the desktop, shell and development shortcuts. Each folder below is a separate Stow package.

## Desktop

| Package | What it controls |
| --- | --- |
| [aerospace](../aerospace/.config/aerospace/aerospace.toml) | Window layouts, gaps, workspace keys and the startup command for JankyBorders. |
| [borders](../borders/.config/borders/bordersrc) | Square, 7-point active border in `#8ba4b0`. Inactive borders are transparent. |
| [ghostty](../ghostty/.config/ghostty/config) | 13 pt JetBrainsMono Nerd Font, a blinking block cursor and copy on selection. The [theme](../ghostty/.config/ghostty/themes/Kanagawa%20Dragon) defines the terminal palette. |
| [zed](../zed/.config/zed/settings.json) | UI and buffer typography, [custom themes](../zed/.config/zed/themes) and [key bindings](../zed/.config/zed/keymap.json). |

### Recreate the [desktop screenshot](../docs/assets/desktop.png)

Open Zed and two Ghostty windows on the same workspace. Focus the right column and use **Option + /** to cycle the layout until the terminals stack vertically. In Fish, run `boo` (an alias for `ghostty +boo`) in the top window and `mo status` in the bottom one. Mole shows live CPU, memory, disk, power and network stats.

## Shell

| Package | What it controls |
| --- | --- |
| [fish](../fish/.config/fish/config.fish) | Carapace completions, zoxide navigation, eza listings and fzf searches backed by fd. |
| [fastfetch](../fastfetch/.config/fastfetch/config.jsonc) | Startup logo and system panels. Remove the `localip` module before sharing screenshots if you want to hide your address. |
| [starship](../starship/.config/starship.toml) | Prompt segments and the `kanagawa_dragon` palette. Change the palette here separately from Ghostty. |
| [bat](../bat/.config/bat/config) | ANSI colors, headers, grid and line numbers for the Fish `cat` alias. |
| [gh](../gh/.config/gh/config.yml) | GitHub CLI preferences. Sign in separately with `gh auth login`. |

The [Fish plugin list](../fish/.config/fish/fish_plugins) records Bass, nvm.fish, Catppuccin, Ayu and fzf.fish. Their files are already in the checkout. Installing [Fisher](https://github.com/jorgebucaran/fisher) is optional. Running `fisher update` can change tracked files.

## Optional integrations

- **GitHub dashboard** — Run `gh extension install dlvhdr/gh-dash` to enable `gpr`.
- **Containers** — Start OrbStack before using Docker Compose or Lazydocker. The `sam` alias expects a separate [docker_purge](https://github.com/sam0rr/docker_purge) executable.
- **Runtimes** — Fish adds paths for Bun and Swiftly. Install them separately if needed. The Brewfile includes Flyctl for the deployment shortcuts.
- **[Bloom](../bloom/.config/bloom/config.json)** — The `bloom` package maps one font definition to Ghostty and Zed. With the separate Bloom CLI installed, use `bloom --peek` to review it and `bloom apply` to write the mapped settings.
- **[Stylus](../stylus/.config/stylus/style.user.css)** — Install the Stylus browser extension and copy the stylesheet into a new style. Choose where to enable it. Its broad selectors change fonts and square off corners across a page. Recopy the CSS after edits.
