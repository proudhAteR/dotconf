[dotconf](../README.md) / Installation · [Apps](apps.md) · [Shortcuts](workflow.md)

# Install on macOS

Start with Git and [Homebrew](https://brew.sh/). These personal configs assume a checkout at `~/dotconf`. GNU Stow targets the parent directory by default, and several Fish shortcuts use that exact path.

## 1. Get the tools

```sh
git clone https://github.com/proudhAteR/config.git ~/dotconf
cd ~/dotconf
brew bundle install
brew bundle check --no-upgrade
```

Review the [Brewfile](../Brewfile) first. For a terminal-only setup, install just the shell tools and font.

```sh
brew install stow fish starship fastfetch carapace bat eza zoxide fzf fd
brew install --cask ghostty font-jetbrains-mono-nerd-font
```

## 2. Preview the links

Back up existing configs you want to keep. Check the Fish startup files for [Swiftly](../fish/.config/fish/conf.d/swiftly.fish) and [Rust](../fish/.config/fish/conf.d/rustup.fish). They source local files unconditionally. Adjust the paths or guard each `source` with `test -f` if those files are missing.

From `~/dotconf`, choose one pair of commands. The first command in each pair simulates the changes. If Stow reports a conflict, compare the files and move the conflicting original to your backup before proceeding.

**Full setup**

```sh
./stow-all.sh -nvR
./stow-all.sh
```

**Terminal only**

```sh
stow -nvR ghostty fish fastfetch starship bat
stow -vR ghostty fish fastfetch starship bat
```

The links point into the checkout. Keep it in place. Editing linked settings also changes the files in this repo.

## 3. Start the apps

- Open Ghostty and run `fish`. To make Fish your login shell, check that `command -v fish` appears in `/etc/shells`, adding the full path on its own line if needed. Then run `chsh -s "$(command -v fish)"` and open a new terminal session.
- Open Zed and check the theme picker. If the italic variant is unavailable, select **Kanagawa Dragon (Blur)**.
- Launch AeroSpace and grant Accessibility access when prompted. It starts JankyBorders. Disable overlapping shortcuts in any other window manager.
- See [Apps & themes](apps.md) for optional extensions and tools.

## Update or unlink

Run `git status` before pulling updates so you can save local changes. After updating, rerun `brew bundle install` and restow your chosen packages.

To unlink the full setup, preview with `./stow-all.sh -nvD`, then run `./stow-all.sh -vD`. For individual packages, use `stow -D ghostty starship` with the names you linked. Restore any backups afterward. Unlinking leaves installed apps in place.
