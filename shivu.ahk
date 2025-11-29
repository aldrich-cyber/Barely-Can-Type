; ------------------------------------------------------------------
; Barely Can Type™ — Slow Human-Like Typist
; Created by Aldrich Jomon
; AutoHotkey v1.1 Classic
; Background typing simulator
; ------------------------------------------------------------------
#NoEnv
#SingleInstance, Force
SetBatchLines, -1
SendMode Input

; ---------- Typing profile ----------
BaseLatency := 180       ; base delay per key (slower)
Variance := 80           ; random variation
CorrectionChance := 10   ; occasional typos

; ---------- Hotkey ----------
F2::
    if (Clipboard = "")
    {
        MsgBox, 48, Empty Clipboard!, Clipboard is empty. Aldrich Jomon is judging.
        Return
    }

    str := Clipboard

    Loop, Parse, str, `n
    {
        line := A_LoopField

        ; Detect code lines for accurate typing
        isCode := RegExMatch(line, "^\s*#|^\s*def|^\s*return|^\s*else|^\s*if|^\s*\w+\s*=")

        Loop, Parse, line
        {
            ch := A_LoopField

            ; Dwell & flight times
            if (isCode)
            {
                Random, dwell, 80, 150       ; slower key hold
                Random, flight, 160, 250     ; slower between keys
            }
            else
            {
                Random, dwell, 70, 140
                Random, flight, 180, 280

                ; occasional sarcastic tray tip
                Random, spit, 1, 50
                if (spit = 1)
                {
                    Random, r, 1, 5
                    if (r = 1)
                        msg := "Aldrich Jomon: Slow and steady… painfully."
                    else if (r = 2)
                        msg := "Aldrich Jomon: Your keyboard needs a coffee break."
                    else if (r = 3)
                        msg := "Aldrich Jomon: Typing carefully, human-style."
                    else if (r = 4)
                        msg := "Aldrich Jomon: Are you even moving your fingers?"
                    else
                        msg := "Aldrich Jomon: Barely Can Type™ engaged."
                    TrayTip, Aldrich Jomon, %msg%, 1
                }

                ; occasional typo
                Random, fail, 1, CorrectionChance
                if (fail = 1)
                {
                    SendInput, {Backspace}
                    Sleep, 150
                }
            }

            Sleep, %dwell%
            SendInput, {Text}%ch%
            Sleep, %flight%
        }

        ; Send real Enter at end of line
        SendInput, {Enter}

        ; Random small pause between lines
        Random, linePause, 200, 400
        Sleep, %linePause%
    }

Return

Esc::ExitApp
