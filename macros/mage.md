# Mage macros (WoW Forever)

Syrinx's set, laid out like Wolframite's bars on Mists Classic (Grobbulus) so the same spell is on the same key in both games. Where Forever lacks Wolframite's spell, the nearest Forever spell takes the key.

## Rules

- Unmodified press is the primary ability. `[mod:ctrl]` is the secondary. Ctrl+Shift (`[mod:ctrl,mod:shift]`, first in the line) is for situational abilities only.
- Same key as Wolframite wherever Forever has the spell.
- Every ability used in combat gets a press, including talents and spells not yet learned (a press does nothing until then). Buffs set up before a fight (armors, Arcane Intellect, Amplify and Dampen Magic), conjures, Slow Fall, Walk on Air and Read Leyline are clicked.
- A macro body is 255 characters at most. Names are 16 characters or fewer; use the `?` icon so `#showtooltip` picks the icon.
- Character macros on Syrinx. Every name starts with M.
- Forever still has spell ranks, so `Blizzard(Rank 1)` works here (it does not on Mists).

## Layout

| Key | Plain | Ctrl | Ctrl+Shift | Wolframite (plain / Ctrl) |
|---|---|---|---|---|
| 1 | Arcane Missiles | Arcane Power | | same |
| 2 | Arcane Blast | Cold Snap | Arcane Wrath | Arcane Blast / Icy Veins |
| 3 | Remove Lesser Curse | Ice Block | Fire Ward | Spellsteal / Ice Block |
| 4 | Blizzard | Blizzard, Rank 1 | Frost Ward | same |
| 5 | Counterspell | Polymorph | | same |
| 6 | Fire Blast | Scorch | | Fire Blast / Mirror Image |
| 7 | Ice Barrier | Presence of Mind | Mana Shield | same |
| 8 | Arcane Explosion | Blast Wave | | Arcane Explosion / Berserking |
| 9 | Blink | Evocation | | same |
| 0 | Flamestrike | Shoot (wand) | | same |
| - | Frostbolt | Ice Lance | | empty |
| = | Fireball | Pyroblast | | Invisibility |
| Q | Frost Nova | Combustion | Cone of Cold | Frost Nova / Combustion (and mounts) |

Where Forever lacks the spell:
- Ctrl+2: Cold Snap for Icy Veins (the Frost cooldown).
- 3: Remove Lesser Curse for Spellsteal (the mage's dispel).
- Ctrl+6: Scorch for Mirror Image (Wolframite's unused Fire Blast macro had Scorch on Ctrl).
- Ctrl+8: Blast Wave for Berserking (Syrinx's race has no combat racial; Blast Wave is AoE next to Arcane Explosion).
- `-` and `=`: Frostbolt and Fireball, the leveling nukes, from Wolframite's unused frostbolt, Lance and fireball macros. `=` replaces Invisibility.

## Talent abilities

| Talent | Tree | Press |
|---|---|---|
| Arcane Power | Arcane (bottom) | Ctrl+1 |
| Arcane Blast | Arcane | 2 |
| Arcane Wrath | Arcane | Ctrl+Shift+2 |
| Presence of Mind | Arcane | Ctrl+7 |
| Cold Snap | Frost | Ctrl+2 |
| Ice Block | Frost | Ctrl+3 |
| Ice Barrier | Frost (bottom) | 7 |
| Ice Lance | Frost | Ctrl+- |
| Blast Wave | Fire | Ctrl+8 |
| Pyroblast | Fire | Ctrl+= |
| Combustion | Fire (bottom) | Ctrl+Q |

## Macros

### M1 Missiles
```
#showtooltip
/cast [mod:ctrl] Arcane Power; Arcane Missiles
```

### M2 Blast
```
#showtooltip
/cast [mod:ctrl,mod:shift] Arcane Wrath; [mod:ctrl] Cold Snap; Arcane Blast
```

### M3 Decurse
```
#showtooltip
/cast [mod:ctrl,mod:shift] Fire Ward; [mod:ctrl] Ice Block; [@mouseover,help,nodead][] Remove Lesser Curse
/cancelaura Ice Block
```
Pressing 3 again while in Ice Block breaks out of it, as on Wolframite.

### M4 Blizzard
```
#showtooltip
/cast [mod:ctrl,mod:shift] Frost Ward; [mod:ctrl] Blizzard(Rank 1); Blizzard
```

### M5 Counter
```
#showtooltip
/cast [mod:ctrl] Polymorph; Counterspell
```

### M6 Fire Blast
```
#showtooltip
/cast [mod:ctrl] Scorch; Fire Blast
```

### M7 Barrier
```
#showtooltip
/cast [mod:ctrl,mod:shift] Mana Shield; [mod:ctrl] Presence of Mind; Ice Barrier
```

### M8 Explosion
```
#showtooltip
/cast [mod:ctrl] Blast Wave; Arcane Explosion
```

### M9 Blink
```
#showtooltip
/cast [mod:ctrl] Evocation; Blink
```

### M10 Flamestrike
```
#showtooltip
/cast [mod:ctrl] Shoot; Flamestrike
```

### M11 Frostbolt
```
#showtooltip
/cast [mod:ctrl] Ice Lance; Frostbolt
```

### M12 Fireball
```
#showtooltip
/cast [mod:ctrl] Pyroblast; Fireball
```

### MQ Nova
```
#showtooltip
/cast [mod:ctrl,mod:shift] Cone of Cold; [mod:ctrl] Combustion; Frost Nova
```
Combustion comes before Frost Nova here; on Wolframite the `[combat]` Frost Nova clause catches Ctrl+Q first, so Combustion never fires there.

## Status

Drafted from SpellDump of Syrinx (level 8) and Wolframite (level 80, Mists Classic). Written to Syrinx's macro file; still to be dragged onto the bars and tested. At level 8 only Fire Blast, Frostbolt, Fireball, Arcane Missiles, Polymorph and Shoot are learned, so most presses do nothing yet.
