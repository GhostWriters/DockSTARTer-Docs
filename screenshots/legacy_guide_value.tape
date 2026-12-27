# callout right "Before | and now" Original Value: +(\S+) ... Current Value: +(\S+)
# callout left "What will | be saved" (Current Value) +│'8081'
# callout left "Values to | copy" (Default Value) +│ ... (Original Value) +│
# callout left "To delete | it" === DELETE ===
# callout bottom "Copy the row to | Current Value" <Select>
# callout bottom "Type in | the row" < Edit >
# callout bottom "Save | or leave" < Done >
Output out/legacy_guide_value.txt
Source settings.tape
Set Columns 88
Set Rows 38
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
# DOZZLE__PORT_8080, the fifth variable
Down@100ms 4
Sleep 500ms
Enter
Wait+Screen /set for DOZZLE__PORT_8080/
Sleep 1s
# Edit, the second button
Right@200ms 2
Enter
Sleep 700ms
End
Backspace@100ms 2
Type "1'"
Sleep 500ms
Enter
Wait+Screen /Current Value: +'8081'/
Sleep 1s
Show
Screenshot out/legacy_guide_value.png
Sleep 200ms
