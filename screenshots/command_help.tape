Output out/command_help.gif
Source settings.tape
Hide
Type "export PS1='$ ' && clear && printf '\033[?25l' && echo '$ ds2 --help' && CLICOLOR_FORCE=1 ds2 --help 2>&1 | head -n 53; sleep 60"
Enter
Wait+Screen /Usage:/
Sleep 1s
Show
Screenshot OUT_DIR/command_help.png
Sleep 200ms
