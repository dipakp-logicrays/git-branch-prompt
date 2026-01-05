#!/bin/bash
# Git Branch Prompt Configuration
# This file contains the shell configuration for displaying git branch in prompt

# Function to parse the current git branch
parse_git_branch() {
    git branch 2> /dev/null | sed -e '/^[^*]/d' -e 's/* \(.*\)/(\1)/'
}

# Color definitions with proper escape codes
RED="\[\033[0;31m\]"
YELLOW="\[\033[0;33m\]"
GREEN="\[\033[0;32m\]"
BLUE="\[\033[0;34m\]"
NO_COLOR="\[\033[0m\]"

# PS1 Prompt: username in green, working directory in blue, git branch in yellow
# Version WITHOUT host:
PS1="${GREEN}\u${NO_COLOR}:${BLUE}\w${NO_COLOR} ${YELLOW}\$(parse_git_branch)${NO_COLOR}\$ "

# Version WITH host (uncomment below and comment above to use):
# PS1="${GREEN}\u@\h${NO_COLOR}:${BLUE}\w${NO_COLOR} ${YELLOW}\$(parse_git_branch)${NO_COLOR}\$ "
