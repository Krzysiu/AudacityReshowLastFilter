# AudacityReshowLastFilter v0.0.2 :headphones::sparkles:

Welcome to the repo that finally gives Audacity users the superpower they've been dreaming of! :rocket:

## Why does this exist? :thinking:

Have you ever used **GIMP**? If so, you know the pure joy of having two separate commands: "Repeat Last Filter" (do exactly what I just did) and **"Reshow Last Filter"** (open the dialog of the last filter with my previous settings). 

Audacity is amazing, but it only gives you "Repeat". If you are testing a complex EQ or a Compressor and the last settings weren't *quite* right, you have to go back through the menus, find the filter, and open it again. **No more!** :no_entry_sign: This script serves as external prosthetics to fullfil something we all secretly dream of.

### The "Reshow" Revolution
* **Repeat:** Applies the effect again. Boom. Done.
* **Reshow (this script):** Opens the effect window again.
* **Use Case:** You're tweaking a "Noise Gate". You apply it, listen... "Eh, too aggressive." Instead of diving into menus, you hit your hotkey, the window pops back up with your previous settings, you tweak one slider, and try again. Pure productivity! :coffee:

* <img width="274" height="427" alt="Main menu of THE application" src="https://github.com/user-attachments/assets/e09dc06f-1f48-4ba5-abd9-d9dcff602144" />

## How to use this magic? :magic_wand:

1.  **Hotkey:** By default, press `Ctrl + Shift + R` while in Audacity.
2.  **Manual Mode:** Right-click the tray icon and pick your filter from the list.
3.  **Automatic Monitoring:** The script "watches" for Audacity effect windows. If you open "Amplify", the script sees it and automatically sets it as your "last filter".

### :art: Know your icons
The tray icon isn't just a pretty face—it actually talks to you!
* <img width="16" height="16" alt="audacityfx32_spy" src="https://github.com/user-attachments/assets/8ee3f3e5-9cb3-498e-92a1-135d466b374c" /> **Monitoring Icon:** means the script is actively "listening" for any windows you open in Audacity.
* <img width="16" height="16" alt="audacityfx16" src="https://github.com/user-attachments/assets/bb57f613-e248-48a0-8884-3193d98e2dfb" /> **Normal Icon:** means the script is in manual mode, waiting for your instructions.



**Pro Tip:** :mouse: **Double-click** the tray icon to quickly toggle between these two states! It's the fastest way to switch modes.

## The Menu & Configuration :desktop_computer:

The tray menu isn't just for show! It tells you exactly what filter is currently "loaded" into your hotkey. 
* Currently, the menu is hardcoded for **Audacity 3.7.1 (English version)** including **OpenVINO AI Effects**.
* **Roadmap:** In the future, I plan to implement automatic "menu scraping" so the script can learn your specific Audacity setup (and language) automatically!

## Technical Deep Dive :nerd_face:

The script operates using the following technical principles:
* **UI Automation:** It utilizes the `WinMenuSelectItem` command to interface directly with the Audacity Win32 menu API. This is more reliable than sending raw keystrokes.
* **Window Monitoring:** When active, a background timer polls `WinGetTitle`. It compares active window titles against a predefined associative array (`Groups`). If a match is found (e.g., the title matches a known effect name), the script updates the internal state.
* **Portability:** Icons are stored as Base64 strings and reconstructed in the `%TEMP%` directory at runtime to ensure the script remains a single-file portable solution.
* **Exit Handling:** Uses `OnExit` labels to ensure temporary assets are purged from the disk upon script termination.

## Customization :hammer_and_wrench:

You can easily edit the top of the script to make it your own:
* **`HotkeyRepeat`**: Change your shortcut (e.g., to `F4` or `Alt+E`; see the [AutoHotkey manual](https://www.autohotkey.com/docs/v1/Hotkeys.htm)).
* **`MonitorEnabled`**: Sets the **default state** when the script starts. Set to `1` to start with monitoring ON, or `0` to start in Manual mode (you can always toggle this later by double-clicking the icon!).
* **`Groups`**: Add your own VSTs or custom plugins to the list so the script can "see" them and update your hotkey automatically.

## Compatibility :window: :penguin:

* **Windows:** Fully tested and working like a charm.
* **Linux/Wine:** There is a good chance this will work using AHK under Wine. If you test it, please let me know in the **Issues** section! :pray:

## About the Icons :art:

The source icons are provided in an **SVG file**. Note that this is a **two-page SVG** (one for the 'ON' state, one for 'OFF'). For the best experience, please use **Inkscape** to view or edit it, as some other viewers might only show the first page.

---

## Support Me! :cup_with_straw:

I spent quite a bit of time perfecting this "kombajn" of productivity to make our lives easier. If this script saved you from a menu-diving induced headache, consider fueling my coding sessions with a caffeine boost! 

**Click the button below to buy me a coffee:**

[!["Buy Me A Coffee"](https://www.buymeacoffee.com/assets/img/custom_images/orange_img.png)](https://www.buymeacoffee.com/krzysiunet)

Or use the direct link: [https://www.buymeacoffee.com/krzysiunet](https://www.buymeacoffee.com/krzysiunet)

**Happy editing!** :sound: :tada:
