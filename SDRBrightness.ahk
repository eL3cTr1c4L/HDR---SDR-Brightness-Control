#Requires AutoHotkey v2.0

exe := A_ScriptDir "\SetSDR.exe"
config := A_ScriptDir "\config.ini"

; Load or create config
if !FileExist(config)
    FileAppend("level=3.0", config)

level := IniRead(config, "sdr", "level", 3.0)

; --- Create OSD GUI once ---
global osd := Gui("+AlwaysOnTop -Caption +ToolWindow")
osd.BackColor := "Black"
osd.SetFont("s12 cWhite")

Adjust(delta) {
    global level, exe, config
    new := level + delta
    new := Max(1.0, Min(6.0, new))

    ; Call helper EXE
    RunWait(exe . " " . level . " " . new, , "Hide")

    level := new
    IniWrite(level, config, "sdr", "level")

    ShowOSD(level)
}

ShowOSD(level) {
    global osd
    osd.Destroy()
    osd := Gui("+AlwaysOnTop -Caption +ToolWindow")
    osd.BackColor := "Black"
    osd.SetFont("s12 cWhite")
    osd.AddText(, "SDR Brightness: " . Round(level, 2))
    osd.Show("x10 y10 NoActivate")
    SetTimer(() => osd.Destroy(), -800)
}

; --- Hotkeys (FN+F5 and FN+F6 will trigger these) ---
^F5::Adjust(-0.2)   ; Ctrl+F5
^F6::Adjust(+0.2)   ; Ctrl+F6

