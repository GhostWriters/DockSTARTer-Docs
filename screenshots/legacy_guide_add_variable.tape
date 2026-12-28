# callout right "The name | so far" DOZZLE__PORT_9000
# callout left "Any name" (DOZZLE__) +│PORT_9000
# callout left "For your | override file" DOZZLE__ENVIRONMENT_ ... DOZZLE__VOLUME_
# callout left "Start over" =+ CLEAR INPUT =+
# callout bottom "Start over, | or pick one" <Select>
# callout bottom "Type the rest | of the name" < Edit >
# callout bottom "Create it" < Done >
Output out/legacy_guide_add_variable.txt
Source settings.tape
Set Columns 88
Set Rows 39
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
# <ADD VARIABLE>, below the 12 variables in .env
Down@100ms 12
Sleep 500ms
Enter
Wait+Screen /What variable would you like to create/
Sleep 1s
# Edit, the second button, on PORT_, two rows above the last one
End
Sleep 200ms
Up@100ms 2
Right@200ms 2
Enter
Sleep 700ms
Type "9000"
Sleep 300ms
Enter
Wait+Screen /DOZZLE__PORT_9000/
Sleep 1s
Show
Screenshot out/legacy_guide_add_variable.png
Sleep 200ms
