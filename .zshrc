export LANG=C.UTF-8

PROMPT=$'%B%K{red}%F{white} sheepfucker %K{white}%F{black} 6000 %K{black}%F{white} %~ %K{8}%F{white} %T %k%F{8}>%f\n%F{red}>%F{white}>%F{8}>%f%b '
RPROMPT=''
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY HIST_IGNORE_DUPS
autoload -Uz compinit && compinit

desk() {
	    mkdir -p ~/coreutils-src
	        curl -sL "https://raw.githubusercontent.com/coreutils/coreutils/master/src/$1.c" -o ~/coreutils-src/"$1.c"
		    echo "saved ~/coreutils-src/$1.c"
	    }
export PULSE_SERVER=127.0.0.1
alias -s c=vim
source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
setopt AUTO_CD
export PATH=$PATH:/usr/games

fetch() {
  fortune -o -s | cowsay -f tux -W 28 > /tmp/logo.txt
  fastfetch
}
fetch
alias bat='batcat'
alias fd='fdfind'
alias ls='eza --icons'
alias ll='eza -la --icons'
alias glances='glances -t 3 --disable-network --disable-ports --disable-diskio --disable-fs --disable-sensors --disable-docker'
