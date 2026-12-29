# Warrior macros (WoW Forever)

One set for every warrior and every spec. A talent ability has its own press in every spec and does nothing until that talent is learned, so the same macros work for any build and either dual spec.

## Rules

- Unmodified press is the primary ability. `[mod:ctrl]` is the secondary.
- Ctrl+Shift (`[mod:ctrl,mod:shift]`) is a third press, for situational abilities only (big cooldowns and emergencies). Put it first in the `/cast` line, or the plain Ctrl clause will catch it.
- Slots 1, 2 and 3 are the Battle, Defensive and Berserker slots. Ctrl switches into that slot's stance, except when already in it.
- When already in that stance, Ctrl fires an ability unique to that stance.
- Slot 4 is always Sunder Armor unmodified.
- Each ability lives on one button only (Whirlwind is on Q).
- Talents belong to a tree, not a spec: any build can take the upper talents of another tree. So every talent ability gets its own press, the same for all builds. The bottom talents of each tree (Shield Slam, Mortal Strike, Bloodthirst) can never be taken together, so they share plain 2, picked with `[known:]`. Concussion Blow and Spearing Strike share Ctrl+6 the same way: our builds never take both, and a build that did would get Concussion Blow.
- A macro body is 255 characters at most; the game cuts off anything past that. Check with a character count when adding lines.
- Macro names are 16 characters or fewer. Use the `?` icon so `#showtooltip` picks the icon.
- Macros are account-wide (the warriors are on separate servers). Every name starts with W.

## Key bindings

Unbind Shift+1 to Shift+6 (Keybindings → Action Bars → Action Bar Page 1 to 6). By default they switch the action bar page, and an unbound Ctrl+Shift+3 to 6 drops the Ctrl and lands on them, flipping the bar instead of firing the macro. With them unbound, Ctrl+Shift+number falls through to the action button like Ctrl+Shift+7 to 10 do. Do this on each character if bindings are saved per character.

Windows also swallows Ctrl+Shift+0 before the game sees it: it is the default keyboard-layout switch hotkey. Turn it off in Settings → Time & language → Typing → Advanced keyboard settings → Input language hot keys → Advanced Key Settings → Change Key Sequence: set Switch Input Language and Switch Keyboard Layout to Not Assigned. Clearing the Chinese IME hotkey (`HKCU\Control Panel\Input Method\Hot Keys\00000104`) alone was not enough.

## Talent abilities

| Talent | Tree | Press |
|---|---|---|
| Shield Slam / Mortal Strike / Bloodthirst | Prot / Arms / Fury (bottom) | 2 |
| Sweeping Strikes | Arms | Ctrl+4 in Battle |
| Death Wish | Fury | Ctrl+Shift+3 |
| Spearing Strike | Arms | Ctrl+6 |
| Concussion Blow | Prot | Ctrl+6 |
| Piercing Howl | Fury | Ctrl+Shift+6 |
| Last Stand | Prot | Ctrl+Shift+9 |
| Reckless Swings | Fury | Ctrl+10 |

## Macros

### W1 Battle
```
#showtooltip
/cast [stance:1,mod:ctrl] Mocking Blow; [mod:ctrl] Battle Stance; [stance:2] Taunt; Execute
```

### W2 Defensive
```
#showtooltip
/cast [stance:2,mod:ctrl] Disarm; [mod:ctrl] Defensive Stance; [known:Shield Slam] Shield Slam; [known:Mortal Strike] Mortal Strike; Bloodthirst
```
Plain 2 is whichever bottom talent the build has.

### W3 Berserker
```
#showtooltip
/cast [mod:ctrl,mod:shift] Death Wish; [nostance:3,mod:ctrl] Berserker Stance; [stance:2] Shield Block; [stance:1] Overpower; [stance:3] Berserker Rage
```
The plain press is each stance's quick reaction: Overpower, Shield Block, Berserker Rage. Berserker Rage stays unmodified so it is quick when stance dancing to avoid fear. Death Wish also grants fear immunity, so it sits on the same button.

### W4 Sunder
```
#showtooltip [mod:ctrl,stance:1] Sweeping Strikes; [mod:ctrl,stance:2] Revenge; Sunder Armor
/cast [mod:ctrl] Eureka!
/cast [mod:ctrl] Blood Fury
/cast [mod:ctrl,stance:1] Sweeping Strikes; [mod:ctrl,stance:2] Revenge; Sunder Armor
```
Sweeping Strikes is planned, not a reaction, so it is on Ctrl (Overpower is plain 3 in Battle).
Each racial is its own line (`Eureka!` for Atraeau, `Blood Fury` for Morla). A racial the character lacks does nothing.

### W5 Interrupt
```
#showtooltip
/cast [mod:ctrl,mod:shift] Intimidating Shout; [mod:ctrl] Slam; [stance:3] Pummel; Shield Bash
```

### W6 Demo Shout
```
#showtooltip
/cast [mod:ctrl,mod:shift] Piercing Howl; [mod:ctrl,known:Concussion Blow] Concussion Blow; [mod:ctrl] Spearing Strike; Demoralizing Shout
```
Ctrl is Concussion Blow with that talent, and Spearing Strike (Battle Stance) without it.

### W7 Cleave
```
#showtooltip
/cast [mod:ctrl,mod:shift] Victory Rush; [nostance:3,mod:ctrl] Rend; Cleave
```
Ctrl+Shift casts Victory Rush in every stance. Rend works only in Battle and Defensive on Forever, so Ctrl casts nothing extra in Berserker (it falls through to Cleave).

### W8 Heroic Strike
```
#showtooltip
/cast [mod:ctrl] Battle Shout; Heroic Strike
```

### W9 Charge
```
#showtooltip
/cast [mod:ctrl,mod:shift] Last Stand; [mod:ctrl] Hamstring; [stance:3] Intercept; Charge
```
With the Vanguard talent, Charge works in Defensive Stance too.

### W9 DPS (a spec without Vanguard)
```
#showtooltip [mod:ctrl] Hamstring; [stance:3] Intercept; Charge
/click [nomod,nostance:3] MultiBarBottomRightButton4 LeftButton 0
/cast [mod:ctrl] Hamstring; [stance:3] Intercept
```
On a character whose other spec has Vanguard, `/cast Charge` fails with "spell not learned" in the spec without it (seen on Morla), and `/cast 11578` does nothing. The name resolves to spell 1240289, the Vanguard version. This is reported on the Blizzard forums (https://us.forums.blizzard.com/en/wow/t/warrior-macro-charge-bug/2427546), where logging out and back in usually clears it, though `/reload` does not; try that before using this macro. This macro clicks a Charge button dragged from the spellbook instead, so Charge must stay on that button (`MultiBarBottomRightButton4` for Morla; hover it and type `/dump GetMouseFoci()[1]:GetName()` to find another). Put it on slot 9 in that spec; the Vanguard spec keeps W9.

### W10 Bloodrage
```
#showtooltip
/cast [mod:ctrl,mod:shift] Challenging Shout; [mod:ctrl] Reckless Swings; Bloodrage
```
Challenging Shout is an emergency taunt, so it is on Ctrl+Shift.

### WQ AoE
```
#showtooltip
/dismount [mounted]
/cast [nocombat,nomounted] Dire Wolf
/cast [mod:ctrl,stance:1] Retaliation; [mod:ctrl,stance:2] Shield Wall; [mod:ctrl,stance:3] Recklessness; [stance:3,combat] Whirlwind; [combat] Thunder Clap
```
Q also mounts and dismounts. Mounted, it dismounts. Out of combat and unmounted, it casts the mount. The AoE clauses on the plain press need `combat`, or the same press would cast Thunder Clap right after the mount. The mount is its own `/cast` line (`Dire Wolf` for Morla); a mount a character lacks does nothing, so add each warrior's mount as another line. 226 of 255 characters. Plain `#showtooltip` follows the first `/cast` line: the icon is the mount out of combat, and a question mark in combat or on a warrior without that mount. That is accepted; a full conditional tooltip (as in W4) does not fit in 255 characters.

## Two-hander DPS talents (32 Arms / 19 Fury)

Mostly dungeons, also usable in PvP. All 51 points. Take them top to bottom; Arms first, then Fury.

### Arms (32)

| Done | Talent | Points | Total in Arms |
|---|---|---|---|
| ☐ | Improved Heroic Strike | 3 | 3 |
| ☐ | Improved Rend | 3 | 6 |
| ☐ | Improved Tactical Mastery | 3 | 9 |
| ☐ | Improved Overpower | 2 | 11 |
| ☐ | Anger Management | 1 | 12 |
| ☐ | Deep Wounds | 3 | 15 |
| ☐ | Impale | 2 | 17 |
| ☐ | Two-Handed Weapon Specialization | 3 | 20 |
| ☐ | Spearing Strike | 1 | 21 |
| ☐ | Weaponmaster | 5 | 26 |
| ☐ | Sweeping Strikes | 1 | 27 |
| ☐ | Bloodthrill | 2 | 29 |
| ☐ | Improved Slam | 2 | 31 |
| ☐ | Mortal Strike | 1 | 32 |

### Fury (19)

| Done | Talent | Points | Total in Fury |
|---|---|---|---|
| ☐ | Cruelty | 5 | 5 |
| ☐ | Unbridled Wrath | 5 | 10 |
| ☐ | Enrage | 5 | 15 |
| ☐ | Piercing Howl | 1 | 16 |
| ☐ | Improved Execute | 2 | 18 |
| ☐ | Reckless Swings | 1 | 19 |

If runners and peeling are rarely a problem, put the Piercing Howl point in Blood Craze instead.

Talent effects are from talentsforever.com (game build 1.60.1.71619). The build is close to the Arms build raiders run on Warcraft Logs; it has not been checked against dungeon or PvP data.

## Status

Tested in game on WoW Forever and working. `[known:]` works on Forever. The W5, W6 and W8 changes of 2026-12-29 (Slam on Ctrl+5, Spearing Strike on Ctrl+6, Intimidating Shout on Ctrl+Shift+5) are in game but not yet confirmed in both specs. Still to see once learned:

- The talent presses for talents not yet taken (Mortal Strike, Bloodthirst, Sweeping Strikes, Death Wish, Spearing Strike, Piercing Howl, Last Stand, Reckless Swings), including whether Sweeping Strikes needs Battle Stance.
- Pummel, Whirlwind and Recklessness need a higher level, so those spots do nothing until learned.
