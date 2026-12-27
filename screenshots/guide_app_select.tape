# callout left "Add" (\[✓\]) .*ActualBudget
# callout left "Turn on" \[ \] +(\[ \]) .*Adminer
# callout left "Instances" (▸) +AirdcPP
# callout left "Its page" AirsonicAdvanced
# callout right "Reset, help, | close" \[↺\] \[\?\] \[×\]
# callout bottom "Save the changes" Apply
# callout bottom "Undo the changes" Reset
Output out/guide_app_select.txt
Source settings.tape
Set Columns 92
Set Rows 30
Hide
Type "export PS1='$ ' && ds2 -l >/dev/null 2>&1; clear && ds2 -S"
Enter
Wait+Screen /Adminer/
Sleep 1s
Space
Down
Sleep 700ms
Show
Screenshot out/guide_app_select.png
Sleep 200ms
