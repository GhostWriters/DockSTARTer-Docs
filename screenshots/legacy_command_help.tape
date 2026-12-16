Output out/legacy_command_help.gif
Source settings.tape
Hide
Type "export PS1='$ ' && clear && printf '\033[?25l' && echo '$ ds --help' && script -qec 'ds --help' /dev/null | head -n 54; sleep 60"
Enter
Wait+Screen /Usage:/
Sleep 1s
Show
Screenshot OUT_DIR/legacy_command_help.png
Sleep 200ms
