#Requires AutoHotkey v2.0
#SingleInstance Force

; Right Alt (AltGr) + a/o/u/s/e = German umlauts/symbols
; Caps Lock is intentionally left untouched (NVDA/JAWS key)

A_IconTip := "US German Umlauts - German umlauts (AltGr)"

>!a::SendText "ä"
>!o::SendText "ö"
>!u::SendText "ü"
>!s::SendText "ß"
>!e::SendText "€"

>!+a::SendText "Ä"
>!+o::SendText "Ö"
>!+u::SendText "Ü"
>!+s::SendText "ẞ"

^m::Send "{AppsKey}"

; Screenshot to clipboard
^!+s::Send "{PrintScreen}"
