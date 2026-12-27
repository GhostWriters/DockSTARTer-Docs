# callout top "Find" (\[ \] Find)
# callout top "For the terminal, SSH or web" (\[ \] Connections)
# callout top "For menus or output" (\[ \] Elements)
# callout left "To tints | and colors" Theme◂ ┣(▸)
# callout left "A theme" ❮ (\(•\) DockSTARTer) ❯
# callout left "Filters" (Variant \(All\)▼)
# callout left "Options" (\[✓\] Borders)
# callout right "Use the options | it suggests" (\[✓\] Load Defaults)
# callout right "Layout of | these lists" (\[▥\]─?━?\[▤\])
# callout right "How it | will look" (Preview: DockSTARTer)
# callout bottom "Save the changes" Apply
Output out/guide_appearance.txt
Source settings.tape
Set Columns 120
Set Rows 34
Hide
Type "export PS1='$ ' && ds2 -l >/dev/null 2>&1; clear && ds2 -M appearance"
Enter
Wait+Screen /Appearance/
Sleep 1s
Show
Screenshot out/guide_appearance.png
Sleep 200ms
