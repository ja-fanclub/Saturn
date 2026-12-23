# Saturn - Quality of life mod for Balatro

Fork of [Saturn](https://github.com/OceanRamen/Saturn) for seeded runs. Otherwise identical to Saturn.

-   **Consumable desync:** with stacked consumables, Perkeo copies the same card it would in vanilla on the same seed.
-   **Stacked consumables:** The Fool, Hex, Ectoplasm and The Wheel of Fortune work when used from a stack, and splitting or merging no longer duplicates cards or loses consumable slots.
-   **Use all:** also works on a stack of Cryptids, with one card in hand selected.
-   **Big hands:** runs of 10 or more identical cards in hand are drawn in one go, so hundreds of copies no longer slow the game down as much.
-   **Memory leak:** closed menus such as Run Info are freed instead of staying in memory.

## Features

-   **Animation Control**

    -   **Game Speed:** Allow increase game speed up to 16x.
    -   **Remove Animations:** Eliminate in-game animations to speed up game loop in later antes.
    -   **Pause after scoring:** Provides some time to shuffle jokers during scoring

-   **Consumable Management**

    -   **Stacking:** Stacking of consumable cards. Merge all negative copies of planets, tarots or other consumables to reduce lag.

-   **Enhanced Deck Viewer**
    -   **Hide Played Cards:** hide played cards in deck view.

## Installation

1. Install [Lovely](https://github.com/ethangreen-dev/lovely-injector) by following instructions in repository page. Make sure your antivirus is not removing it;
2. Download [latest release](https://github.com/ja-fanclub/Saturn/releases/latest) of mod by selecting `Source code (zip)` option;
3. Put a folder from archive into game's `Mods` folder (can be found in `%appdata%/Balatro/Mods`). Make sure there's no "folder with folder with mod" situation;
4. Start a game. If all done correctly, new button should appear in options menu;

## Contributing

Contributions are welcome! If you found any bug or want a new feature, [make an issue](https://github.com/ja-fanclub/Saturn/issues).
