# prompt

prompton='\[\e[7;1m\]'
promptoff='\[\e[0m\]'

PS1=("$prompton \u@\h $promptoff $prompton \w $promptoff $prompton $? $promptoff \n\$ ")

unset prompton
unset promptoff

# path

PATH=/opt/homebrew/bin:$PATH:~/bin:~/arpconfig/bin:~/homebrew/bin/:~/git/actium/bin:~/Applications/MacVim.app/Contents/bin:/Applications/MacVim.app/Contents/bin/:/opt/homebrew/Cellar/perl/5.34.0/bin

PATH="/Users/aaron/perl5/bin${PATH:+:${PATH}}"; export PATH;
export PERL5LIB=$HOME/git/actium/lib:$HOME/git/List-Flat/lib:$HOME/git/Array-2D-pm/lib:$HOME/git/English-Control/lib:$HOME/git/Array-2D/lib/:$HOME/githook-perltidy/lib:$HOME/ReallyNegative/lib
PERL5LIB="/Users/aaron/perl5/lib/perl5${PERL5LIB:+:${PERL5LIB}}"; export PERL5LIB;
PERL_LOCAL_LIB_ROOT="/Users/aaron/perl5${PERL_LOCAL_LIB_ROOT:+:${PERL_LOCAL_LIB_ROOT}}"; export PERL_LOCAL_LIB_ROOT;
PERL_MB_OPT="--install_base \"/Users/aaron/perl5\""; export PERL_MB_OPT;
PERL_MM_OPT="INSTALL_BASE=/Users/aaron/perl5"; export PERL_MM_OPT;

if [ -e ~/perl5/perlbrew/etc/bashrc ]; then
    source ~/perl5/perlbrew/etc/bashrc
fi

# aliases / functions

. ~/arpconfig/alias.sh


# miscellaneous stuff

set -o ignoreeof

export LSCOLORS=GxCxHxHxdxHxHxDxDxGxGx
export CLICOLOR=
export LS_COLORS="di=01;36:ln=01;32:pi=01;37:so=01;37:ex=01;33:bd=01;37:cd=01;37"
export CDPATH=.:~
export FTP_PASSIVE=1
export BLOCKSIZE=1024
export EDITOR=/usr/bin/vi
export VR=~/Applications/MacVim.app/Contents/Reeources/vim/runtime

export ZIPOPT="-b /tmp/"

if [ ! -d /var/tmp/$USER ]; then
  mkdir /var/tmp/$USER
fi
if [ ! -d /var/tmp/$USER/vim-backups ]; then
  mkdir /var/tmp/$USER/vim-backups
fi
if [ ! -d /var/tmp/$USER/vim-swap ]; then
  mkdir /var/tmp/$USER/vim-swap
fi

export LDFLAGS=-L/usr/local/opt/openssl/lib
export CPPFLAGS=-I/usr/local/opt/openssl/include
export BASH_SILENCE_DEPRECATION_WARNING=1


if [ -e ~/bin/localprofile.sh ]; then
   . ~/bin/localprofile.sh
fi
