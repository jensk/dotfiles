# Fish-shell version of ~/.aliases

if test -f /usr/sbin/grc
    alias grc='grc --colour=auto'
    alias ping='grc ping'
    alias last='grc last'
    alias netstat='grc netstat'
    alias traceroute='grc traceroute'
    alias gcc='grc gcc'
    alias configure='grc ./configure'
    alias tail='grc tail'
    alias head='grc head'
end

# General
#---------------------------
alias j='z'
alias cpr='rsync --archive --human-readable --progress --stats'
function nocomment --description 'Print file content without blank lines or comments'
    egrep -v '^[ \t]*#|^[ \t]*$' $argv
end
alias p='ps -ax'
alias tf='tail -f'
alias killall='killall --verbose'
alias free='free -t -m'
alias reload='exec fish'
alias running_services='systemctl list-units --type=service --state=running'

# The du family
#---------------------------
alias du='du --human-readable --total'
alias dus='du --max-depth=1 | sort -h'

# The ls family
#---------------------------
#alias l='ls -lh --color=auto --show-control-chars --human-readable --time-style="+%Y-%m-%d %H:%M:%S" --group-directories-first'
#alias l='eza --long --group-directories-first'
alias l='ls --sort=modified'

# ADMIN :: Common
#---------------------------
alias rm_host='ssh-keygen -R'
alias ramusage='ps -auxf | sort -nr -k 4 | head -10'
alias ramusage2='ps -A --sort -rss -o comm,pmem | head -n 11'
alias nst='sudo netstat -nltup'
alias dmesg_check='dmesg | egrep -i -e "(fail|warn|error|unable)"'
alias checktime='/usr/lib/nagios/plugins/check_time -H ptbtime2.ptb.de -w 1 -c 2'
alias dirserv='python -m SimpleHTTPServer 8080'
alias dc='docker compose'

function genpw --description 'Generate a random alphanumeric password; usage: genpw [length]'
    set -l len 16

    if test (count $argv) -gt 0
        set len $argv[1]
    end

    tr -dc 'A-Za-z0-9' < /dev/urandom | head -c $len
    echo
end

# ADMIN :: Logs
alias syslog="journalctl --system --user --follow -n 100 --grep='^(?!.*\[UFW )'"
alias allsyslog='tail -f /var/log/messages /var/log/*.log /var/log/nginx/error_log /var/log/mysql/mysqld.err'
alias sqllog='tail -f /var/log/mysql/mysqld.err'
alias mongolog='tail -f /var/log/mongodb/mongodb.log'
alias nginxlog='tail -f /var/log/nginx/*'
alias emergelog='tail -f /var/log/emerge*'
alias puppetlog='tail -f /var/log/puppet/agent.log'

# GIT
#---------------------------
alias st='git st'
alias gl='git l'
alias gp='git push'
alias gpo='git push origin'
alias gpom='git push origin master'
alias ci='git ci'
alias co='git co'
alias lol='git lol'
alias hist='git hist'
alias gd='git diff'
alias gds='git diff --staged'
alias glog="git log --graph --pretty=format:'%Cred%h%Creset %an: %s - %Creset %C(yellow)%d%Creset %Cgreen(%cr)%Creset' --abbrev-commit --date=relative"
alias gr='git restore'
alias grs='git restore --staged'
#alias commit='pi-raw -ne -ns -np --model openai-codex/gpt-5.6-terra:high -p "please commit"
alias commit='pi-raw -ne -ns -np --model deepseek/deepseek-v4-flash -p "please commit"'

# PHP
#---------------------------
alias a='bin/art'
alias cu='bin/composer update'

# add all to a wip commit
alias wip='git add .; and git commit --no-verify --message wip'

# enable experimental plan mode for opencode with alias
alias oc='env OPENCODE_EXPERIMENTAL=1 oc-cc'

alias sudo='sudo '
