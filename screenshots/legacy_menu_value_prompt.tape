Output out/legacy_menu_value_prompt.gif
Source settings.tape
Hide
Type "export PS1='$ ' && clear && ds -M config"
Enter
Wait+Screen /Edit Global Variables/
Sleep 1s
# Edit Global Variables, the second item
Down@100ms 1
Enter
Wait+Screen /TZ=/
Sleep 1s
# TZ_DOWN is set by take.sh: TZ's line less the first variable's
Down@100ms TZ_DOWN
Sleep 500ms
Enter
Wait+Screen /What would you like set for/
Sleep 1s
Show
Screenshot ../docs/assets/legacy_menu_value_prompt.png
Sleep 200ms
