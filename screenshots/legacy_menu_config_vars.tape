Output out/legacy_menu_config_vars.gif
Source settings.tape
Hide
Type "export PS1='$ ' && clear && ds -M config"
Enter
Wait+Screen /Configure Applications/
Sleep 1s
# Configure Applications, the fourth item
Down@100ms 3
Enter
Wait+Screen /Dozzle/
Sleep 1s
# DOZZLE_DOWN is set by take.sh: Dozzle's place in the added apps
Down@100ms DOZZLE_DOWN
Sleep 500ms
Enter
Wait+Screen /Edit Application Variables/
Sleep 1s
Show
Screenshot ../docs/assets/legacy_menu_config_vars.png
Sleep 200ms
