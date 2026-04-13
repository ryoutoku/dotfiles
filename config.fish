if status is-interactive
    # Commands to run in interactive sessions can go here
end

alias vi='/usr/bin/vim'

## for windows explorer (required win10 creators update)
alias open='explorer.exe'

# cd > ls
function cd
  builtin cd $argv
    ls -a
end

# aliases for git
alias g="git"
alias ga="git add"
alias gb="git branch"
alias gba="git branch -a"
alias gbd="git branch --merged | grep -v -e develop -e (git branch --contains) | xargs git branch -d"
alias gc="git checkout"
alias gcb="git checkout -b"
alias gcm="git commit -m"
alias gd="git diff"
alias gfp="git fetch --prune"
alias gll="git log --pretty=format:'%C(yellow)%h%Cred%d\\ %Creset%s%Cblue\\ [%cn]' --decorate --numstat"
alias glo="git log --graph --date=iso --pretty='[%ad]%C(auto) %h%d %Cgreen%an%Creset : %s'"
alias gp="git push"
alias gs="git status"

# aliases
alias rm="rm -rf"
alias cp="cp -r"


# for ssh
if status is-interactive
    keychain --eval --quiet id_ed25519 | source
end

# for starship
starship init fish | source

set -gx GPG_TTY $(tty)
set -gx OLLAMA_HOST http://localhost:11434
set -gx OLLAMA_NUM_THREADS 16
set -gx PATH $HOME/.local/bin $HOME/bin /usr/local/bin $PATH
/home/invis/.local/bin/mise activate fish | source


# Activate the global uv virtual environment
if test -d "$HOME/.venv"
    source "$HOME/.venv/bin/activate.fish"
else
    echo "No virtual environment found in ~/.venv"
end
