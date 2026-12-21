# FocusActionBars

[![Latest Release](https://img.shields.io/github/v/release/AzCii/wow-focus-action-bars?label=version&color=2ea44f)](https://github.com/AzCii/wow-focus-action-bars/releases/latest)
[![GitHub Repo](https://img.shields.io/badge/github-repo-blue?logo=github)](https://github.com/AzCii/wow-focus-action-bars)
[![CurseForge](https://img.shields.io/badge/CurseForge-Available-F16436?logo=curseforge&logoColor=white)](https://www.curseforge.com/wow/addons/focusactionbars)

Shows selected standard Blizzard action bars only when you have a focus target set, and any spell placed on those bars is cast directly at your focus target.

## Features
- **Automatic Visibility:** Selected action bars start hidden on login or `/reload`, appear when you set a focus target, and hide again as soon as your focus is cleared or dies.
- **Automatic Focus Casting:** Any standard spell or item placed on an enabled bar casts directly on your focus target without changing your primary target or requiring `@focus` macros.
- **Combat Safe:** Uses alpha transparency (`SetAlpha`) for visibility so bars update smoothly in and out of combat, and safely queues button attribute changes until combat ends if settings are adjusted mid-fight.
- **Per-Character Configuration:** Choose which action bars are controlled independently for each character (all bars default to unchecked).

## Configuration
1. Open the Game Menu (`Esc`) and go to **Options > AddOns > FocusActionBars**.
2. Check the standard action bars (Action Bar 2 through 8) you want to show only with a focus target.
3. Drag spells directly from your Spellbook onto the enabled bar(s).
4. Use WoW's built-in **Set Focus** / **Clear Focus** keybinds or unit frame menus as normal.

*Note: Custom macros with explicit target conditionals (such as `/cast [@target]`) override the bar's automatic focus targeting.*

## Installation
1. Place the `FocusActionBars` folder into your World of Warcraft `Interface\AddOns\` directory.
2. Restart the game (or log out to the Character Selection screen) and ensure **FocusActionBars** is enabled in the AddOns list.
