# Saturn fork for seeded runs

Changes compared to the original [Saturn](https://github.com/OceanRamen/Saturn), which covers everything else, including installation:

-   **Consumable desync:** with stacked consumables, Perkeo copies the same card it would in vanilla on the same seed.
-   **Stacked consumables:** The Fool, Hex, Ectoplasm and The Wheel of Fortune work when used from a stack, and splitting or merging no longer duplicates cards or loses consumable slots.
-   **Use all:** also works on a stack of Cryptids, with one card in hand selected.
-   **Splitting:** hover a stack and press 1 to 9 to split that many cards off.
-   **Use + sell:** a button on Wraiths that uses the whole stack and sells each joker right after it's made. Split off the ones you want to use normally.
-   **Big hands:** runs of 10 or more identical cards in hand are drawn in one go, so hundreds of copies no longer slow the game down as much.
-   **Memory leak:** closed menus such as Run Info are freed instead of staying in memory.
