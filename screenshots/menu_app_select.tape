Output out/menu_app_select.gif
Source settings.tape
Hide
# ds2 -l reads every template first, so -S starts quickly enough to
# answer the terminal's image check and show the graphic logo.
Type "export PS1='$ ' && ds2 -l >/dev/null 2>&1; clear && ds2 -S"
Enter
Wait+Screen /Adminer/
Sleep 2s
Show
Screenshot OUT_DIR/menu_app_select.png
Sleep 200ms
