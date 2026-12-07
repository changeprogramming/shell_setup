### DEFINITIONS
# secrets in ~/.zshenv
# note any commands in ~/.zprofile

export WORKTREE=$DEV_DIR/worktree
export FONTCONFIG_PATH=~/kicad/fonts.conf

# Claude Code defaults
export EDITOR="idea"

### ALIASES

alias k=kubectl
alias l="ls -lah"
alias p="pwd"
alias tf="terraform"
alias kicad-cli=$KICAD_BINARIES/kicad-cli

### HELPER FUNCTIONS

function work {
  local branch=master

  if [[ -n $1 ]]
  then
    branch=$1
  fi

  git worktree add -b $branch $WORKTREE/$branch && idea $WORKTREE/$branch
}

function listPortsInUse {
 (lsof -Pn -i4 | grep LISTEN)
}

function latestHash {
  local relativeIdx=0

  if [[ -n $1 ]]
  then
    relativeIdx=$1
  fi

  (git rev-parse HEAD~$relativeIdx | cut -c1-6)
}

siteurls(){
   # crawls and enumerates all urls for a site. Beware because you can be banned as a robot

   if [ $# -eq 0 ]; then
       echo "siteurls must be given a domain";
       exit 0;
   fi

   ARG_1=$1

   wget -r --reject-regex '\?|.pdf|.PDF|.gif|.GIF|.jpg|.JPG|.png|.PNG|.zip|.ZIP|.css|.CSS|.js|.JS|.ico|.ICO' $ARG_1 2>&1 | grep --line-buffered -Eo "http.*"
}

### PATH SHIMS / LANGUAGE MANAGERS

# nvm

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

nvm use 24
export NODE_PATH=`npm root -g`

# Python

export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - zsh)"

eval "$(pyenv virtualenv-init -)"

# Java

export JAVA_HOME=`/usr/libexec/java_home -v 17`
