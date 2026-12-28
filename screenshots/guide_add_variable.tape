# callout left "Type a | name" > DOZZLE__
# callout left "Or start | from one" Generic ... Volume
# callout left "Usual ones | it lacks" Stock Variables
# callout left "Add it" Create
Output out/guide_add_variable.txt
Source settings.tape
Set Columns 90
Set Rows 34
Hide
Type "export PS1='$ ' && ds2 -l >/dev/null 2>&1; clear && ds2 --edit-app dozzle"
Enter
Wait+Screen /Configure Dozzle/
Sleep 1s
Alt+a
Sleep 900ms
Show
Screenshot out/guide_add_variable.png
Sleep 200ms
