# callout top "Themes, tints | and colors" ▸Theme◂ ... Overrides
# callout top "Find" \[ \] Find
# callout top "Use the options | it suggests" \[✓\] Load Defaults
# callout top "For the terminal, | SSH or web" \[ \] Connections
# callout top "For menus | or output" \[ \] Elements
# callout left "A theme" ❮ \(•\) DockSTARTer ❯
# callout left "Filters" Variant \(All\)▼ ... Source \(All\)▼
# callout left "Options" \[✓\] Borders ... Markdown Hyperlinks
# callout bottom "Save the changes" Apply
# callout bottom "How it will look" Item 2 +User Descrip(tion)
Output out/guide_appearance.txt
Source settings.tape
Set Columns 140
Set Rows 34
Hide
Type "export PS1='$ ' && ds2 -l >/dev/null 2>&1; clear && ds2 -M appearance"
Enter
Wait+Screen /Appearance/
Sleep 1s
Show
Screenshot out/guide_appearance.png
Sleep 200ms
