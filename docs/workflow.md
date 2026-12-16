[dotconf](../README.md) / [Installation](installation.md) · [Apps](apps.md) · Shortcuts

# Shortcuts & scripts

## Keyboard

My [Keychron V1 keymap](../keymap.json) lives at the repository root. [Zed’s keymap](../zed/.config/zed/keymap.json) controls shortcuts inside the editor.

## AeroSpace

In the [window manager config](../aerospace/.config/aerospace/aerospace.toml), `alt` means Option (⌥).

| Keys | Action |
| --- | --- |
| ⌥ J / K / I / L | Focus left / down / up / right |
| ⌥ ⌃ J / K / I / L | Move the window in that direction |
| ⌥ A / S / D / F | Switch to workspace 1 / 2 / 3 / 4 |
| ⌥ Z / X / C / V | Switch to workspace 5 / 6 / 7 / 8 |
| Add ⌃ to a workspace shortcut | Send the window there |
| ⌥ Tab | Return to the previous workspace |
| ⌥ / or ⌥ . | Cycle tile or accordion orientation |
| ⌥ B | Balance window sizes |
| ⌥ ⌃ − / = | Shrink / grow by 50 |
| ⌥ ⌃ ; then F | Toggle floating |
| ⌥ ⌃ ; then Esc | Reload the config |

## Fish

[Fish abbreviations](../fish/.config/fish/config.fish) expand as you type. Use `abbr --show` to inspect them.

| Input | Action |
| --- | --- |
| Ctrl F / G / R / V | Search directories, Git log, history or variables |
| `ll` / `la` / `tree` | List details, include hidden files or show a tree |
| `zz` / `conf` | Open this directory or the dotfiles in Zed |
| `gi` / `gd` / `ghs` | Show Git status, diff or history graph |
| `gpr` / `gw` | Open gh-dash or the repository in a browser |
| `d` / `dc` | Open Lazydocker or run Docker Compose |
| `ffdoc` / `gdoc` / `ddoc` / `fdoc` / `udoc` | Read the local fzf, Git, Docker, Fly or utility notes |
| `rld` | Reload Fish settings |

## Repository scripts

Run these from `~/dotconf`.

- [stow-all.sh](../stow-all.sh) passes every package containing a `.config` directory to Stow. It defaults to verbose restow. See [installation](installation.md) for previews and removal.
- [fortune-gca.sh](../fortune-gca.sh) commits with a random fortune as the message. Install the optional dependency with `brew install fortune` and review `git status` first. Running `sh ./fortune-gca.sh` includes staged changes and **all modifications and deletions of tracked files**, even unstaged ones. Untracked files stay out.
