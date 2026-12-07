# ~/.bashrc_ops : operator-style shell setup
# Timestamped history, a per-day command log, session recording, housekeeping.
# Load it by adding this line to the end of ~/.bashrc:
#     [ -f ~/.bashrc_ops ] && . ~/.bashrc_ops

# Only apply to interactive shells (not scripts or scp).
case $- in *i*) ;; *) return ;; esac

# ---------------------------------------------------------------- history ---
HISTSIZE=100000                 # commands kept in memory
HISTFILESIZE=200000             # commands kept in ~/.bash_history
HISTTIMEFORMAT='%F %T  '        # `history` shows date and time per command
HISTCONTROL=ignorespace         # a command typed with a leading space is NOT
                                # saved or logged. Use that for anything secret.
shopt -s histappend             # append to the history file, never overwrite
shopt -s cmdhist                # keep multi-line commands as one entry

# ---------------------------------------------------------------- logging ---
# Every command goes to ~/.logs/cmd/YYYY-MM-DD.log as one line:
#   UTC time | terminal | working dir | exit code | command
OPS_LOG_DIR="$HOME/.logs"
mkdir -p "$OPS_LOG_DIR/cmd" "$OPS_LOG_DIR/sessions"
chmod 700 "$OPS_LOG_DIR"

__ops_num() {                   # history number of the most recent command
    local line; line=$(HISTTIMEFORMAT='' history 1)
    [[ $line =~ ^\ *([0-9]+) ]] && echo "${BASH_REMATCH[1]}"
}
__ops_lastnum=$(__ops_num)      # so the previous session's last command
                                # is not logged again when a shell opens

__ops_log() {
    local rc=$?                 # exit code of the command that just ran
    history -a                  # flush it to the history file right away,
                                # so other tabs and a crash don't lose it
    local line num cmd
    line=$(HISTTIMEFORMAT='' history 1)
    if [[ $line =~ ^\ *([0-9]+)\ +(.*)$ ]]; then
        num=${BASH_REMATCH[1]}; cmd=${BASH_REMATCH[2]}
        if [[ $num != "$__ops_lastnum" ]]; then
            printf '%s | %s | %s | rc=%s | %s\n' \
                "$(date -u +%FT%TZ)" "$(tty 2>/dev/null | sed 's#/dev/##')" \
                "$PWD" "$rc" "$cmd" >> "$OPS_LOG_DIR/cmd/$(date -u +%F).log"
            __ops_lastnum=$num
        fi
    fi
    # Text shown in the prompt when the last command failed.
    if [[ $rc -ne 0 ]]; then __ops_flag=" [rc=$rc]"; else __ops_flag=""; fi
}
# Run __ops_log before every prompt. Guarded so re-sourcing doesn't stack it.
case "$PROMPT_COMMAND" in
    *__ops_log*) ;;
    *) PROMPT_COMMAND="__ops_log${PROMPT_COMMAND:+; $PROMPT_COMMAND}" ;;
esac

# ----------------------------------------------------------------- prompt ---
# Line 1: [local date time] user@host:folder  [rc=N if the last command failed]
# Line 2: $
# The timestamp makes screenshots and scrollback self-documenting.
PS1='\n\[\e[90m\][\D{%F %T}]\[\e[0m\] \[\e[32m\]\u@\h\[\e[0m\]:\[\e[34m\]\w\[\e[31m\]${__ops_flag}\[\e[0m\]\n\$ '

# ------------------------------------------------------ session recording ---
# rec [name]   records everything on screen, input and output, with timing.
# Type `exit` to stop. Replay with:
#   scriptreplay --log-timing FILE.timing --log-out FILE.log
rec() {
    local f; f="$OPS_LOG_DIR/sessions/$(date -u +%Y%m%dT%H%M%SZ)_${1:-session}"
    echo "Recording to $f.log  (type 'exit' to stop)"
    script -q --log-out "$f.log" --log-timing "$f.timing"
}

# ------------------------------------------------------------ housekeeping ---
shopt -s checkwinsize           # re-wrap lines after the window is resized
shopt -s globstar               # `**` matches folders recursively: ls **/*.yml
shopt -s cdspell                # forgive small typos in `cd`

# Compress command logs older than a week. Quiet, and cheap to run each start.
find "$OPS_LOG_DIR/cmd" -name '*.log' -mtime +7 -exec gzip -q {} + 2>/dev/null

# ---------------------------------------------------------------- aliases ---
alias ll='ls -lah --color=auto'         # long list, hidden files, sizes
alias grep='grep --color=auto'
alias ..='cd ..'
alias ...='cd ../..'
alias rm='rm -I'                        # ask once before deleting 4+ files
alias cp='cp -i'                        # ask before overwriting
alias mv='mv -i'
alias now='date -u +%FT%TZ'             # current time in UTC
alias ports='ss -tulpn'                 # listening ports and their programs
alias myip='ip -br addr'                # interfaces and addresses, brief
alias h='history | tail -n 40'          # last 40 commands with timestamps
alias oplog='tail -n 40 "$OPS_LOG_DIR/cmd/$(date -u +%F).log"'   # today's log

mkcd() { mkdir -p "$1" && cd "$1"; }    # make a folder and enter it
hgrep() { history | grep -i -- "$*"; }  # search history: hgrep ssh
