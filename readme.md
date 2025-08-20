A small library-type addon for 1.12 to easily macro automatic usage of Warmth of Forgiveness into spell casts. It adds one function:

`ForgiveMe(missingMana)` - looks for Warmth of Forgiveness in your trinket slots, and uses it if it's not on cooldown and if you've spent more than `missingMana` from your total mana.<br />
Example: `/run ForgiveMe(1100)` would attempt to use Warmth of Forgiveness at 6499/7600 mana or below.

ForgiveMe is as light-weight as possible. It is **disabled by default** since not a lot of your characters will own this trinket. It has no GUI, no slash commands, creates no frames, registers no events, and saves no settings to WTF.