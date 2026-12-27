# callout left "The file" \*\*\* \S+/\.env \*\*\*
# callout left "Comments" ### File: ... ### Vars updated:
# callout left "Variables" DOZZLE__ENABLED ... DOZZLE__VOLUME_DOCKER_SOCKET
# callout left "Add one" <ADD VARIABLE>
# callout left "What the | variable is" Enable or disable
# callout bottom "Change it" <Select>
# callout bottom "Delete it" <Remove>
# callout bottom "Back to | the apps" < Back >
Output out/legacy_guide_variables.txt
Source settings.tape
Set Columns 88
Set Rows 42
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
Screenshot out/legacy_guide_variables.png
Sleep 200ms
