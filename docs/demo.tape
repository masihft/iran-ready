# Renders docs/demo.gif. Run from the repo root: vhs docs/demo.tape
# Hidden npx shim: runs this checkout instead of the published package.
Output docs/demo.gif

Set Shell "bash"
Set FontSize 16
Set Width 1240
Set Height 500
Set Padding 20
Set Theme "Catppuccin Mocha"
Set TypingSpeed 45ms

Hide
Type "cd tests/fixtures/react-app && export PS1='$ ' && npx() { shift; node ../../../scripts/scan.js $@; }; clear"
Enter
Sleep 1s
Show

Type "npx iran-ready scan"
Sleep 400ms
Enter
Wait+Screen@20s /findings:/
Sleep 3s

Type "echo $?   # 1 = blocked services found, so CI fails"
Enter
Sleep 4s
