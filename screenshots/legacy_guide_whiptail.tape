# engine whiptail
# callout left "Delete the | variable" === DELETE ===
# callout left "Type a | value" <CUSTOM VALUE>
# callout bottom "Only two buttons" └─+┘ ... └─+┘
Output out/legacy_guide_whiptail.txt
Source settings.tape
Set Columns 88
Set Rows 32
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
Show
Screenshot out/legacy_guide_whiptail.png
Sleep 200ms
