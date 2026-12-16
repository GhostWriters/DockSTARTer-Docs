Output out/legacy_command_help.gif
Source settings.tape
Hide
Type "export PS1='$ ' && clear && echo '$ ds --help' && script -qec 'ds --help' /dev/null | head -n 52"
Enter
Wait+Screen /Usage:/
Sleep 1s
Show
Screenshot ../docs/assets/legacy_command_help.png
Sleep 200ms
