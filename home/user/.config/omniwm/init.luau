-- Open a new Alacritty window; `msg` can fail on macOS, so fall back to a new process
omniwm.keymap.set("Command+Return", omniwm.act.launch({
    "/bin/sh",
    "-c",
    "/Applications/Alacritty.app/Contents/MacOS/alacritty msg create-window || open -na Alacritty",
}))
