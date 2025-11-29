autoload -U colors && colors	# Load colors
PS1="%B%{$fg[red]%}[%{$fg[yellow]%}%n%{$fg[green]%}@%{$fg[blue]%}%M %{$fg[magenta]%}%~%{$fg[red]%}]%{$reset_color%}$%b "

# Lines configured by zsh-newuser-install
HISTFILE=~/.config/zsh/histfile
HISTSIZE=1000000
SAVEHIST=1000000
setopt autocd
stty stop undef
bindkey -v
# End of lines configured by zsh-newuser-install
# The following lines were added by compinstall
zstyle :compinstall filename '/home/rdc/.zshrc'

autoload -U compinit
zstyle ':completion:*' menu select
zmodload zsh/complist
compinit
_comp_options+=(globdots)
# End of lines added by compinstall

if [[ -n $SSH_CONNECTION ]]; then
	PS1="%B%{$fg[red]%}[%{$fg[yellow]%}%n%{$fg[green]%}@%{$fg[blue]%}%M %{$fg[magenta]%}%~ %{$fg[cyan]%}SSH %{$fg[red]%}]%{$reset_color%}$%b "
fi
if [ -f /usr/share/zsh-antidote/antidote.zsh ]; then
	source '/usr/share/zsh-antidote/antidote.zsh'
	antidote load
fi
if [ -f ${ZDOTDIR:-~}/.antidote/antidote.zsh ]; then
	source ${ZDOTDIR:-~}/.antidote/antidote.zsh
	antidote load
fi
export EDITOR=/usr/bin/nvim
. ~/.aliasrc
