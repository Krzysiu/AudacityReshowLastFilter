#Persistent
#NoEnv

; ==============================================================================
; USER CUSTOMIZATION SECTION
; ==============================================================================

; Set your preferred shortcut here 
; Documentation: https://www.autohotkey.com/docs/v1/Hotkeys.htm 
HotkeyRepeat := "^+r" 

; Default monitoring state: 1 = ON (starts with iconMonitor), 0 = OFF (starts with iconNormal)
Global MonitorEnabled := 1 

; Internal mapping to Audacity's "Effect" submenus. 
; Change these values if Audacity updates its menu names.
Global Map := { "MenuVol": "Volume and Compression"
            , "MenuFade": "Fading"
            , "MenuPitch": "Pitch and Tempo"
            , "MenuEQ": "EQ and Filters"
            , "MenuNoise": "Noise Removal and Repair"
            , "MenuReverb": "Delay and Reverb"
            , "MenuDist": "Distortion and Modulation"
            , "MenuSpec": "Special"
            , "MenuSpect": "Spectral Tools"
            , "MenuLeg": "Legacy"
            , "MenuVINO": "OpenVINO AI Effects" }

; List of effects available in the tray menu.
; Adding an item here will create a new entry in the corresponding submenu.
; Names also are connected to window monitoring (excluding "...")
Groups := { "MenuVol": ["Amplify...", "Auto Duck...", "Compressor...", "Limiter...", "Loudness Normalization...", "Normalize..."]
        , "MenuFade": ["Adjustable Fade...", "Crossfade Clips", "Crossfade Tracks...", "Fade In", "Fade Out", "Studio Fade Out"]
        , "MenuPitch": ["Change Pitch...", "Change Speed and Pitch...", "Change Tempo...", "Paulstretch...", "Sliding Stretch..."]
        , "MenuEQ": ["Bass and Treble...", "Filter Curve EQ...", "Graphic EQ...", "High-Pass Filter...", "Low-Pass Filter...", "Notch Filter...", "Shelf Filter..."]
        , "MenuNoise": ["Click Removal...", "Clip Fix...", "Noise Gate...", "Noise Reduction...", "Repair"]
        , "MenuReverb": ["Delay...", "Echo...", "Reverb..."]
        , "MenuDist": ["Distortion...", "Phaser...", "Tremolo...", "Vocoder...", "Wahwah..."]
        , "MenuSpec": ["Invert", "Repeat...", "Reverse", "Truncate Silence...", "Vocal Reduction and Isolation..."]
        , "MenuSpect": ["Spectral Delete", "Spectral Edit Multi Tool", "Spectral Edit Parametric EQ...", "Spectral Edit Shelves..."]
        , "MenuLeg": ["Classic Filters...", "Legacy Compressor...", "Legacy Limiter..."]
        , "MenuVINO": ["OpenVINO Music Separation", "OpenVINO Noise Suppression", "OpenVINO Super Resolution"] }

; ==============================================================================
; ASSET GENERATION (Base64 Icons)
; ==============================================================================

; Generates icons at runtime. Change the Base64 strings to customize visuals.
iconMonitor := SaveBase64Icon("iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAMAAAAoLQ9TAAAB11BMVEX/n5//n5//oaH/np7/n5//nZ3/n58SEhL/AAD+qqoAAADgvb3/GBj/Ghr2urr/oaH/nZ3oAAD/oKD/AQHVAAD/Gxv/LCz/bm6Ff3//LS37Ly/3Cgr+trazs7P+ra3+m5uWLi7xEhLzGhrdwMDLt7f/pqb+srLtt7f/DQ3ZAADgvr6opqa6r6/cfX0VFBQVFRUEBAT9qKjjDAxBAwPrk5P+FhauNzcDAAD/cnJNTU31v7/9ubl9Ojq9AQH+hIT5CAj/Kyv8pKSJh4fLxcX8trb9u7uTk5OOfn7hysrUysrrLi71xcX9tLTd0NCoqKisrKzl0NDj1NRVVVUuLS28urr7s7Pyu7uDgoIBAAAZGRnbz8/WAAAiIiJMTEzTu7v+rKymoKBPAAC9AAAXFxfhx8fhyckPDw8QAACdlpb+rq6Lh4dAQED+l5fsNDTvAAAvLy/nxcXswMBSUVG8AABGAwPRyMj/pKRCPz/6YGD/EhLoEhLY1NT+qan/oqLW0dHAgoL3Hx/1qalBQED5eXmjKCjjCgrewsIHBwfAU1Phu7tBPz/4h4f+NTXkDAzhvr5qZmbRwsL/fn7+DQ3uFRX6Cwv/Li7/c3O9q6u+RkbZiIj+tbX+n5/+qKipgRP2AAAABnRSTlP9zC7OzS/lFv+RAAAA9UlEQVR4XmNgZWZggwMGZiYGZiEZVSBTTl6AjY1TjY2RgUHLLI7fQkpaSUPMTkdCnYGBTUVQUVLURFvWW1xUwUCZDSigySHMo6un78xpaGQMFojm4DBtMeeytLK2sQULiNg7ODpxcWW5uLq5ewAFPL1m+rD5+vkHsAUGBYeEMoSFR0RG8XPHxPLFJyQmJacwpKalc2VkcrNn8+Xk5onkFzAUFhWXlJZxs5dXVHJwVFXXMNTW1Tc0snGzNzXzCnO0toFsae/gEe9k7+rm7ekVBFrL0Nc/YaLYpMlTpk7jnD4D6HQWoVlAzwnMnsMG9RwTC7L3GZkAVVAzz/IZGCkAAAAASUVORK5CYII=", MonitorEnabled)
iconNormal := SaveBase64Icon("iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAMAAAAoLQ9TAAAB8lBMVEVlxP9mxP9kwv9lxP9lxf9nw/9lxP8AAP+py+Bnxf93yv4SEhIAAABGh/+W0fYAAOgAANURHf9mxP9jwf8AANlcnf6K0v54y/6Ez/4JD/+vy92rv8uXzO0cNv9/yv4RIf+Im+umpqgJCvcfNv+ywdNIjf8uLpYEBAQZGvOvzN2qv8twyP8BAf98goV8ftwUFBUVFRUSE/Fut/6DwP0MDOMDA0Gzs7MAANYSGP4oKKMAAAMmNftNTU2e1PWQ0/06On0BAb2ps7oICPkeNP9/vPzBx8uFiYuN0fyU1f2Tk5N+fo690+Go1fXEztQVH/+HiNmI0P3K1t2oqKisrKzD1+XL2uNVVVUtLS65u7yHz/uZ0PKBgoMAAAEZGRnJ1Ntoxf8iIiJMTEw1N656zP6coqYAAE8AAL0XFxe30eG70uEPDw8AABCRmJ1+zf6Gh4lAQEBntv4zNewAAO8vLy+x0uem0exRUVIAALwDA0bCzNFsx/8/P0JObPoMF/8SEujR1dh1yf5qxv/N09aCgsAfH/eJvvVAQEFiiPkQH/8BAv8KCuOyzd4HBwdPVcCmyOE/P0FsmPgQIP8pPP4MDOSpy+FkZ2q5yNFQmv8cN/8LD/4UFe4LDPohNv9Jjv+kr71ER76WzO0uLuuJ0f51uv53x/6Dz/5hDOyOAAAABnRSTlP9zi7MzS+cUnifAAABAElEQVR4XmNgZWRggwMGRiYGRk4xbSBTzkiYjU1cgo2ZgYEjSYVT1VpJQ1JW1FFXhoGBTZrfUFleQdHMh9dPTV2TjYFNS4RdR1BP38CVy9jEVAokYM7ObmFpxWNja2fvABYQcHJ2yePhcXP38PTyZmMQ8l3oH8AWGBQcIhQaFh4RyRAVHRMbF8+RkMiXnJKalp7BkJmVzZOTy8Gdz1dQWCRQXMJQWlZeUVnFwV1dU8vOXlffwNDY1NzSysbB3dbe0cne1c0GdFhPryBvH3f/hImTJvMDHcYwZeq06TNmzpo9Zy7XvPkLGBhYOBcBPSe8eAkbGxvXUqDnmFiQvc/MBACbAziTc/g84gAAAABJRU5ErkJggg==", !MonitorEnabled)

; ==============================================================================
; SYSTEM INITIALIZATION
; ==============================================================================

appVer := "0.0.2"
Global LastSelectedMenu := ""
Global LastSelectedItem := ""
Global CurrentEffectHeader := "[set effect]"
Global LastAudacitySub := ""
Global LastAudacityItem := ""

Hotkey, %HotkeyRepeat%, RepeatHotkeyHandler

; Build submenus for each effect group
For MenuName, Items in Groups {
    For each, Item in Items
        Menu, %MenuName%, Add, %Item%, MenuHandler
}

; Build the main Tray Menu
Menu, MainEffects, Add, Audacity Filter Repeat v%appVer%, EmptyHandler
Menu, MainEffects, Disable, Audacity Filter Repeat v%appVer%
Menu, MainEffects, Add, %CurrentEffectHeader%, EmptyHandler
Menu, MainEffects, Disable, %CurrentEffectHeader%
Menu, MainEffects, Add 

For MenuName, Items in Groups
    Menu, MainEffects, Add, % Map[MenuName], :%MenuName%

Menu, MainEffects, Add 
Menu, MainEffects, Add, Support the project, SupportSub
Menu, MainEffects, Add, Script webpage, WebpageSub
Menu, MainEffects, Add 
Menu, MainEffects, Add, Monitor Audacity windows, ToggleMonitor
if (MonitorEnabled)
    Menu, MainEffects, Check, Monitor Audacity windows

Menu, MainEffects, Add, Exit script, ExitSub

Menu, Tray, NoStandard
Menu, Tray, Add, Show Menu, ShowMenu
Menu, Tray, Default, Show Menu
OnMessage(0x404, "AHK_NOTIFYICON")

SetTimer AudacityWatcher, 500
return 

; ==============================================================================
; EVENT HANDLERS
; ==============================================================================

RepeatHotkeyHandler:
    if !WinActive("ahk_exe audacity.exe")
        return
        
    if (LastAudacityItem = "") {
        MsgBox, 64, No Filter Set, No filter has been selected yet.`n`nPlease select a filter from the system tray menu`nor open an effect window in Audacity (if monitoring is enabled).
        return
    }
    
    WinMenuSelectItem, ahk_exe audacity.exe, , Effect, %LastAudacitySub%, %LastAudacityItem%
return

AHK_NOTIFYICON(wParam, lParam) {
    if (lParam = 0x204) { ; Right Click
        Menu, MainEffects, Show
    } else if (lParam = 0x203) { ; Double Click
        GoSub, ToggleMonitor
    }
    return 0 ; Block left click
}

ToggleMonitor:
    MonitorEnabled := !MonitorEnabled
    if (MonitorEnabled) {
        Menu, MainEffects, Check, Monitor Audacity windows
        Menu, Tray, Icon, % iconMonitor
    } else {
        Menu, MainEffects, Uncheck, Monitor Audacity windows
        Menu, Tray, Icon, % iconNormal
    }
return

MenuHandler:
    UpdateSelection(A_ThisMenuItem, A_ThisMenu)
return

UpdateSelection(ItemName, MenuName) {
    global
    if (LastSelectedMenu != "")
        Menu, %LastSelectedMenu%, Uncheck, %LastSelectedItem%
    
    Menu, %MenuName%, Check, %ItemName%
    LastAudacitySub := Map[MenuName]
    LastAudacityItem := ItemName

    ShortMap := { "MenuVol": "Vol", "MenuFade": "Fade", "MenuPitch": "Pitch", "MenuEQ": "EQ", "MenuNoise": "Noise", "MenuReverb": "Rev", "MenuDist": "Dist", "MenuSpec": "Spec", "MenuSpect": "Spect", "MenuLeg": "Leg", "MenuVINO": "VINO" }
    NewHeader := ShortMap[MenuName] . " > " . ItemName
    
    try Menu, MainEffects, Rename, %CurrentEffectHeader%, %NewHeader%
    CurrentEffectHeader := NewHeader
    LastSelectedMenu := MenuName
    LastSelectedItem := ItemName
}

AudacityWatcher:
    if (!MonitorEnabled || !WinActive("ahk_exe audacity.exe"))
        return
    
    WinGetTitle, ActiveTitle, A
    if (ActiveTitle = "" || InStr(ActiveTitle, "Audacity"))
        return

    For MenuName, Items in Groups {
        For each, Item in Items {
            CleanItem := StrReplace(Item, "...")
            if (ActiveTitle = CleanItem) {
                if (LastSelectedItem = Item)
                    return
                UpdateSelection(Item, MenuName)
                return
            }
        }
    }
return

; ==============================================================================
; MENU SUBS & HELPERS
; ==============================================================================

ShowMenu:
    Menu, MainEffects, Show
return

SupportSub:
    Run, https://buymeacoffee.com/krzysiunet
return

WebpageSub:
    Run, https://github.com/Krzysiu/AudacityReshowLastFilter
return

ExitSub:
    FileDelete, % iconMonitor 
    FileDelete, % iconNormal
    ExitApp

EmptyHandler:
return

; This is actually a very cool function, which allows you to pack icon into
; AHK v1 file. Main "repository" of this function and full documentation:
;   https://gist.github.com/Krzysiu/c9f0f5462e555923ef9f2ba7438a0182
SaveBase64Icon(sBase64, setAsTrayIcon := true) {
    static CRYPT_STRING_BASE64 := 0x00000001
    DllCall("crypt32\CryptStringToBinary", "ptr", &sBase64, "uint", 0, "uint", CRYPT_STRING_BASE64, "ptr", 0, "uint*", nSize, "ptr", 0, "ptr", 0)
    VarSetCapacity(bin, nSize, 0)
    if !(DllCall("crypt32\CryptStringToBinary", "ptr", &sBase64, "uint", 0, "uint", CRYPT_STRING_BASE64, "ptr", &bin, "uint*", nSize, "ptr", 0, "ptr", 0))
        return ""

    cleanName := StrReplace(A_ScriptName, ".ahk", "")
    icoPath := A_Temp "\" cleanName "_" A_Now "_" A_MSec ".png"

    f := FileOpen(icoPath, "w")
    if (IsObject(f)) {
        f.RawWrite(bin, nSize)
        f.Close()
        if (setAsTrayIcon) {
            Menu, Tray, Icon, %icoPath%
        }
        return icoPath
    }
    return ""
}