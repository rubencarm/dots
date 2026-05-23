autoload -U colors && colors	# Load colors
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


autoload -Uz vcs_info
setopt prompt_subst
precmd() { vcs_info
    zstyle ':vcs_info:git:*' formats '%b'
    	if [[ -z ${vcs_info_msg_0_} ]]; then
        	# Oh hey, nothing from vcs_info, so we got more space.
        	# Let's print a longer part of $PWD...
            PS1="%B%{$fg[red]%}[%{$fg[yellow]%}%n%{$fg[green]%}@%{$fg[blue]%}%M %{$fg[magenta]%}%~%{$fg[red]%}]%{$reset_color%}$%b "
    	else
        	# vcs_info found something, that needs space. So a shorter $PWD
        	# makes sense.
            PS1="%B%{$fg[red]%}[%{$fg[yellow]%}%n%{$fg[green]%}@%{$fg[blue]%}%M %{$fg[magenta]%}%~%{$fg[red]%}] %{$fg[green]%}(${vcs_info_msg_0_})%{$reset_color%} $%b "
    	fi
}
export RPROMPT='%t'

export EDITOR=/usr/bin/nvim
export PATH="$HOME/.emacs.d/bin:$PATH"
. ~/.aliasrc
