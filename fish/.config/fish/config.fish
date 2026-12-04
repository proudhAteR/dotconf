# ─── Environment Variables ────────────────────────────────────────────────────
# Editor setup
if type -q zed
    set -gx EDITOR "zed --wait"
    set -gx VISUAL "zed --wait"
end

# Swift developpement
set -gx PATH $HOME/.swiftly/bin $PATH 

# ─── Path & Integrations ──────────────────────────────────────────────────────

# 1. Homebrew (macOS)
if test -d /opt/homebrew
    eval (/opt/homebrew/bin/brew shellenv)
end

# 2. OrbStack
if test -f ~/.orbstack/shell/init.fish
    source ~/.orbstack/shell/init.fish 2>/dev/null || :
end

# 3. Zoxide (Better 'cd')
if type -q zoxide
    zoxide init fish --cmd cd | source
end

# 4. Fly.io
set -gx FLYCTL_INSTALL "$HOME/.fly"
if test -d "$FLYCTL_INSTALL/bin"
    fish_add_path "$FLYCTL_INSTALL/bin"
end


#5. Fuzzy finder config
if type -q fzf
    fzf_configure_bindings --directory=\cf --git_log=\cg --history=\cr --variables=\cv
end

#6. Carapace config for completion
set -Ux CARAPACE_BRIDGES 'zsh,fish,bash,inshellisense' # optional
carapace _carapace | source

# ─── Interactive Session Only ─────────────────────────────────────────────────
if status is-interactive

    # Fastfetch (System Info)
    if type -q fastfetch
        fastfetch --config "$HOME/.config/fastfetch/config.jsonc"
    end
    abbr --add fast fastfetch

    #Starfish
    starship init fish | source

    # ─── Abbreviations & Aliases ──────────────────────────────────────────────
    # To remove abbr run "abbr -e <abbr>"
    # To list abbrs run "abbr --list"
    #
    # Navigation
    abbr --add .. "cd .."
    abbr --add ... "cd ../.."

    # Files & Safety
    # Force confirmation on overwrites/deletes
    alias mv="mv -i"
    alias cp="cp -i"
    alias rm="rm -I"

    # Modern 'ls' replacement: 'eza', otherwise standard 'ls'
    if type -q eza
        alias ls="eza --icons --group-directories-first"
        alias ll="eza -l --icons --group-directories-first --git"
        alias la="eza -la --icons --group-directories-first --git"
        alias tree="eza --tree --icons"
    else
        alias ll="ls -l"
        alias la="ls -la"
    end

    # Modern 'cat' replacement
    if type -q bat
        alias cat="bat"
    end

    # Git
    abbr --add g "git"
    abbr --add ga "git add"
    abbr --add gaa "git add -A"
    abbr --add gc 'git commit -m'
    abbr --add gca 'git commit -am'
    abbr --add game "git commit --amend --no-edit"
    abbr --add gp "git push"
    abbr --add gpf "git push --force"
    abbr --add gf "git fetch --prune"
    abbr --add gu "git fetch --prune && git pull --rebase" #update project
    abbr --add gpl "git pull"
    abbr --add gr "git pull --rebase" #rebase
    abbr --add gd "git diff"
    abbr --add gds "git diff --stat"
    abbr --add grm "git branch -d" #rm branch
    abbr --add gR "git branch -D"
    abbr --add gch "git checkout" #go to branch
    abbr --add gob "git checkout -b"
    abbr --add gb "git branch"
    abbr --add gba "git branch -a" #list all the branches
    abbr --add gm "git merge"
    abbr --add gs "git stash"
    abbr --add gsh "git show"
    abbr --add gsp "git stash pop -q"
    abbr --add gst "git stage"
    abbr --add gsta "git stage ."
    abbr --add gres "git reset --hard HEAD"
    abbr --add gi "git status -s -b -M"
    abbr --add gra "git remote add"
    abbr --add ghs "git log --graph --decorate --all" #git history

    #Github CLI
    abbr --add g- "gh dash"
    abbr --add gw "gh repo view --web"

    # Docker
    abbr --add d "lazydocker"
    abbr --add dc "docker compose"
    abbr --add dup "docker compose up -d"
    abbr --add dub "docker compose up -d --build"
    abbr --add dwn "docker compose down"
    abbr --add dwnv "docker compose down -v"

    # Fly.io
    if type -q fly
        abbr --add fdep "fly deploy"
        abbr --add fst "fly status"
        abbr --add flg "fly logs"
        abbr --add fssh "fly ssh console"
    end

    # Utils
    abbr --add clr "clear"
    abbr --add keygen "openssl rand -base64" # do not forget to specify the length of the key after
    abbr --add z "zed"
    abbr --add zz "zed ." #zed here
    alias conf="zed ~/dotconf"
    alias sam="docker_purge" # script created by sam to purge docker https://github.com/sam0rr/docker_purge.git
    alias boo="ghostty +boo"
    alias sf="set-font"

    #docs
    abbr --add ffdoc "cat ~/dotconf/fish/.config/fish/fzf.txt"
    abbr --add gdoc "cat ~/dotconf/fish/.config/fish/git.txt"
    abbr --add fdoc "cat ~/dotconf/fish/.config/fish/fly.txt"
    abbr --add ddoc "cat ~/dotconf/fish/.config/fish/docker.txt"
    abbr --add udoc "cat ~/dotconf/fish/.config/fish/utils.txt"
    abbr --add ffmore "fzf_configure_bindings --help"

    # Reload Config
    abbr --add rld "source ~/.config/fish/config.fish; fish_greeting"
end

# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH
