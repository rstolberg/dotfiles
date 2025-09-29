# If you come from bash you might have to change your $PATH.
export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"
export PATH=/usr/local/swift/usr/bin:$PATH
export PATH=/usr/bin/R:$PATH
export EDITOR="nvim"
export VISUAL="nvim"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="robbyrussell"


# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git)

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for Glocal and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aljiases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

# Bind Ctrl+j and Ctrl+k for command history navigation
bindkey '^J' down-line-or-history
bindkey '^K' up-line-or-history


alias zs="nvim ~/.zshrc"
alias cd="__zoxide_z"
alias p="nvim ~/.profile"
alias l="ls -al"
alias k="nvim ~/.config/kitty/kitty.conf"
alias i="nvim ~/.config/i3/config"
alias d="cd ~/school/mnt;ls -al"
alias minecraft="~/school/mnt/minecraft-launcher/minecraft-launcher"
alias po="poweroff"
alias n="nvim ~/.config/nvim/init.lua"
alias cop="xsel -b"
alias D="tmux detach"
alias fd='cd "$(fdfind -H --type d | fzf)"'
alias t='nvim ~/.tmux.conf'
alias maxd='bluetoothctl remove 08:FF:44:24:FE:B9'
alias maxc='bluetoothctl scan on; bluetoothctl connect 08:FF:44:24:FE:B9'
alias nvimc='nvim --headless -c'
alias nc="cd ~/.config/nvim/lua"
alias td="tmux detach"
alias ta="tmux attach"
alias rr="gcc -o survey survey.c;./survey"

maxc

# Generated for envman. Do not edit.
[ -s "$HOME/.config/envman/load.sh" ] && source "$HOME/.config/envman/load.sh"



# BLUETOOTHCTL CONNECTION SCIRPT

max() {
	local count=10
	local maxc='bluetoothctl connect 08:FF:44:24:FE:B9'
    disconnect "08:FF:44:24:FE:B9"
	for ((i=1; i<=count; i++)); do
		bluetoothctl connect 08:FF:44:24:FE:B9
		sleep 3
	done && break
}




if [[ -z "$TMUX" && -z "$SKIP_SCHOOL_SELECT" ]]; then
  school_startup() {
    local selected_dir
    echo "Select your desired directory:"
    selected_dir=$(find ~/school ~/Documents ~/Documents/school ~/Desktop/school -type d 2>/dev/null | fzf --height 40% --reverse --border --exit-0)

    # Always clear the screen after fzf exits
    clear
    
    # Hit enter to move cursor to new line
    echo

    if [[ -n $selected_dir ]]; then
      cd "$selected_dir"
      local session_name=$(basename "$selected_dir" | tr '.' '_')

      # Check if session already exists
      if tmux has-session -t "$session_name" 2>/dev/null; then
        echo "Attaching to existing session: $session_name"
        tmux attach-session -t "$session_name"
      else
        echo "Creating new session: $session_name"
        tmux new-session -s "$session_name"
      fi
    else
      # If no directory selected (ESC pressed or empty result)
      # Additional enter for clean prompt
      echo
      clear
    fi
  }

  school_startup
fi
# bindkey -s '^f' 'school_startup<CR>'
#bindkey -s '^t' 'tmux choose-tree<CR>'
#bindkey -s '^f' 'nvim $(fzf)\n'



alias ff="school_startup"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

eval "$(zoxide init zsh --no-cmd)"
