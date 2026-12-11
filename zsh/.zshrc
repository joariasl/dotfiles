# ZSH Config
HISTSIZE=100000
SAVEHIST=50000

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
#plugins=(git)
plugins=(
  git
  colored-man-pages
  colorize
  docker
  kubectl
  kubectx
  aws
  terraform
  opentofu
  mvn
  gradle
  sops
)

eval "$($HOME/.local/bin/mise activate zsh)" # added by https://mise.run/zsh

# Set up fzf key bindings and fuzzy completion
source <(fzf --zsh)

# Starship.rs
eval "$(starship init zsh)"

### Added by Zinit's installer
if [[ ! -f $HOME/.local/share/zinit/zinit.git/zinit.zsh ]]; then
    print -P "%F{33} %F{220}Installing %F{33}ZDHARMA-CONTINUUM%F{220} Initiative Plugin Manager (%F{33}zdharma-continuum/zinit%F{220})…%f"
    command mkdir -p "$HOME/.local/share/zinit" && command chmod g-rwX "$HOME/.local/share/zinit"
    command git clone https://github.com/zdharma-continuum/zinit "$HOME/.local/share/zinit/zinit.git" && \
        print -P "%F{33} %F{34}Installation successful.%f%b" || \
        print -P "%F{160} The clone has failed.%f%b"
fi

source "$HOME/.local/share/zinit/zinit.git/zinit.zsh"
autoload -Uz _zinit
(( ${+_comps} )) && _comps[zinit]=_zinit

export LS_COLORS="$(vivid generate ansi)"

## Aloxaf/fzf-tab configuration
# disable sort when completing `git checkout`
zstyle ':completion:*:git-checkout:*' sort false
# set descriptions format to enable group support
# NOTE: don't use escape sequences (like '%F{red}%d%f') here, fzf-tab will ignore them
zstyle ':completion:*:descriptions' format '[%d]'
# set list-colors to enable filename colorizing
# shellcheck disable=SC2296
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
# force zsh not to show completion menu, which allows fzf-tab to capture the unambiguous prefix
zstyle ':completion:*' menu no
# preview directory's content with eza when completing cd
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza -1 --color=always $realpath'
# custom fzf flags
# NOTE: fzf-tab does not follow FZF_DEFAULT_OPTS by default
# zstyle ':fzf-tab:*' fzf-flags --color=fg:1,fg+:2 --bind=tab:accept
# To make fzf-tab follow FZF_DEFAULT_OPTS.
# NOTE: This may lead to unexpected behavior since some flags break this plugin. See Aloxaf/fzf-tab#455.
zstyle ':fzf-tab:*' use-fzf-default-opts yes
# switch group using `<` and `>`
zstyle ':fzf-tab:*' switch-group '<' '>'

## Zinit Setting

# Recover OMZ history configuration for history management (like file `.oh-my-zsh/lib/history.zsh`)
# without ice to avoid lose history in case perform commands befure prompt is loaded
zinit snippet OMZL::history.zsh

# Recover OMZ git plugin functionality
zinit ice wait"0" lucid
zinit snippet OMZL::git.zsh

# Recover OMZ key bindings. Load before history-substring-search
zinit ice wait"0" lucid
zinit snippet OMZL::key-bindings.zsh

# Set up fzf key bindings and fuzzy completion (after key-bindings)
zinit ice id-as"fzf-init" wait"0" lucid atload'(( $+commands[fzf] )) && source <(fzf --zsh)'
zinit light zdharma-continuum/null

# Recover OMZ aliases like `l`, `..`, `la`
zinit ice wait"0" lucid
zinit snippet OMZL::directories.zsh

zinit ice blockf
zinit light zsh-users/zsh-completions

# from ${plugins} of oh-my-zsh
for plugin in "${plugins[@]}"; do
  # zinit ice wait"0" lucid
  zinit ice wait"1" lucid
  zinit snippet "OMZP::${plugin}"
done

# Interactive menu for fzf when press TAB (must be before highlighting)
# Load it after zsh-completions
zinit ice wait"0" lucid
zinit light Aloxaf/fzf-tab

zinit ice wait"0" lucid atload"!_zsh_autosuggest_start"
zinit light zsh-users/zsh-autosuggestions

# zcompinit and zicdreplay for completion system initialization using autoload compinit; compinit
zinit ice wait"0" lucid atinit"zicompinit; zicdreplay"
zinit light zdharma-continuum/fast-syntax-highlighting

# Carapace
zinit ice id-as"carapace" wait"0" lucid atload'
  source <(carapace _carapace)
'
zinit light zdharma-continuum/null
