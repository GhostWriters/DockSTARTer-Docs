# callout left "Ticked: it | will be added" \[\*\]
# callout left "You are | here" (\[ \]) Adguard
# callout left "More below" ↓\(\+\)
# callout bottom "Add and | remove" < Done >
# callout bottom "Change | nothing" <Cancel>
# callout bottom "Leave | DockSTARTer" < Exit >
Output out/legacy_guide_app_select.txt
Source settings.tape
Set Columns 88
Set Rows 30
Hide
Type "export PS1='$ ' && clear && ds -M config"
Enter
Wait+Screen /Select Applications/
Sleep 1s
# Select Applications, the third item
Down@100ms 2
Enter
Wait+Screen@5m /< *Done *>/
Sleep 1s
Space
Down
Sleep 500ms
Show
Screenshot out/legacy_guide_app_select.png
Sleep 200ms
