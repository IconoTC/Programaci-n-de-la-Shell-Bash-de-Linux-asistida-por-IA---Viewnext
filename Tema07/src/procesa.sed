#!/usr/bin/sed -f
/nologin$/d
s/bash/zsh/g
s/.*/###&###/
