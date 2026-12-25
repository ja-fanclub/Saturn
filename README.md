# Saturn fork for seeded runs

Changes compared to the original [Saturn](https://github.com/OceanRamen/Saturn), which covers everything else, including installation:

-   **Consumable desync:** with stacked consumables, Perkeo copies the same card it would in vanilla on the same seed.
-   **Stacked consumables:** The Fool, Hex, Ectoplasm and The Wheel of Fortune work when used from a stack, and splitting or merging no longer duplicates cards or loses consumable slots.
-   **Use all:** also works on a stack of Cryptids, with one card in hand selected.
-   **Use + sell:** a button on a stack of Wraiths uses them one after another and sells each joker they make. It stops at Baron, Blueprint, Brainstorm and Burnt Joker, so you can keep them.
-   **Big hands:** runs of 10 or more identical cards in hand are drawn in one go, so hundreds of copies no longer slow the game down as much.
-   **Memory leak:** closed menus such as Run Info are freed instead of staying in memory.
