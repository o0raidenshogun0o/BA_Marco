#Requires AutoHotkey v2.0
#SingleInstance Force
#MaxThreadsPerHotkey 2
SetMouseDelay -1        ; Bỏ delay giữa các lần click → spam mượt hơn
SetKeyDelay -1, -1      ; Bỏ delay giữa các lần gửi phím
; ==============================================================================
; SPAM MACRO
; ==============================================================================
Spam(Card) {
    SendEvent Card
    Sleep 1
    Click
}

SpamRepeat(Card) {
    cb := Spam.Bind(Card)
    SetTimer(cb, 1)
    KeyWait(RegExReplace(A_ThisHotkey, "^.*&\s*|^[~$*<>+^!#]+"))
    SetTimer(cb, 0)
}

; ==============================================================================
; HOTKEY SPAM
; ==============================================================================
#HotIf WinActive("ahk_exe BlueArchive.exe")
Numpad1::SpamRepeat(1)
Numpad2::SpamRepeat(2)
Numpad3::SpamRepeat(3)
Numpad4::SpamRepeat(4)
Numpad5::SpamRepeat(5)
#HotIf