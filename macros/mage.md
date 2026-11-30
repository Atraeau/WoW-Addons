# Mage macros (WoW Forever)

Syrinx's frost set, built for pulling big packs and killing them with AoE (Frost Nova, Blizzard, Cone of Cold, Arcane Explosion). It follows Wolframite's keys on Mists Classic (Grobbulus) where that still makes sense.

This set is spec-specific: it has no presses for Fire talents (Pyroblast, Blast Wave, Combustion) or for Arcane Power, Arcane Blast and Arcane Wrath. That leaves the Ctrl presses free for lower ranks. Another spec would get its own set.

## Rules

- Keys are 1 to 0 and Q only, like the warrior and paladin sets.
- Unmodified press is the primary ability. `[mod:ctrl]` is the secondary. Ctrl+Shift (`[mod:ctrl,mod:shift]`, first in the line) is for situational abilities only.
- Downranks are `Spell(Rank 1)`: the cheapest version, for when the effect matters and the damage does not (a snare, a slow, a root, tagging a mob). Forever keeps ranks, so this works here.
- Every ability used in combat gets a press, including talents and spells not yet learned (a press does nothing until then). Buffs set up before a fight (armors, Arcane Intellect, Amplify and Dampen Magic), conjures, Slow Fall, Walk on Air and Read Leyline are clicked.
- A macro body is 255 characters at most. Names are 16 characters or fewer; use the `?` icon so `#showtooltip` picks the icon.
- Character macros on Syrinx. Every name starts with M.

## Layout

| Key | Plain | Ctrl | Ctrl+Shift | Wolframite (plain / Ctrl) |
|---|---|---|---|---|
| 1 | Arcane Missiles | Ice Lance | | Arcane Missiles / Arcane Power |
| 2 | Frostbolt | Frostbolt, Rank 1 | Cold Snap | Arcane Blast / Icy Veins |
| 3 | Remove Lesser Curse | Ice Block | Fire Ward | Spellsteal / Ice Block |
| 4 | Blizzard | Blizzard, Rank 1 | Frost Ward | same |
| 5 | Counterspell | Polymorph | | same |
| 6 | Fireball | Fire Blast | Scorch | Fire Blast / Mirror Image |
| 7 | Ice Barrier | Presence of Mind | Mana Shield | same |
| 8 | Arcane Explosion | Arcane Explosion, Rank 1 | | Arcane Explosion / Berserking |
| 9 | Blink | Evocation | | same |
| 0 | Flamestrike | Shoot (wand) | | same |
| Q | Frost Nova, Rank 1 | Cone of Cold | Cone of Cold, Rank 1 | Frost Nova, Rank 1 / Combustion |

- Ctrl+2: Frostbolt Rank 1 is the cheap snare for kiting and for pulling a mob into the pack.
- Ctrl+4: Blizzard Rank 1 tags the pack and slows it (with the slowing talent) for little mana. Plain Blizzard does the killing.
- Ctrl+8: Arcane Explosion Rank 1 finishes off low mobs cheaply.
- Q: Frost Nova Rank 1 roots for the same time as the top rank and costs less, as on Wolframite. Cone of Cold is on Ctrl+Q, the next press of the pack rotation; its Rank 1 on Ctrl+Shift+Q is the cheap slow.
- Ctrl+1: Ice Lance, for shatter hits on frozen targets and for casting on the move.
- Ctrl+Shift+2: Cold Snap resets Frost Nova, Cone of Cold, Ice Barrier and Ice Block when a pull goes wrong.
- 6: Fireball for mobs immune to Frost, with Fire Blast and Scorch beside it.

## Talent abilities

| Talent | Tree | Press |
|---|---|---|
| Ice Lance | Frost | Ctrl+1 |
| Cold Snap | Frost | Ctrl+Shift+2 |
| Ice Block | Frost | Ctrl+3 |
| Ice Barrier | Frost (bottom) | 7 |
| Presence of Mind | Arcane | Ctrl+7 (a frost build can reach it) |

Left out (other specs): Arcane Power, Arcane Blast, Arcane Wrath, Pyroblast, Blast Wave, Combustion.

## Macros

### M1 Missiles
```
#showtooltip
/cast [mod:ctrl] Ice Lance; Arcane Missiles
```

### M2 Frostbolt
```
#showtooltip
/cast [mod:ctrl,mod:shift] Cold Snap; [mod:ctrl] Frostbolt(Rank 1); Frostbolt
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

### M6 Fireball
```
#showtooltip
/cast [mod:ctrl,mod:shift] Scorch; [mod:ctrl] Fire Blast; Fireball
```

### M7 Barrier
```
#showtooltip
/cast [mod:ctrl,mod:shift] Mana Shield; [mod:ctrl] Presence of Mind; Ice Barrier
```

### M8 Explosion
```
#showtooltip
/cast [mod:ctrl] Arcane Explosion(Rank 1); Arcane Explosion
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

### MQ Nova
```
#showtooltip
/cast [mod:ctrl,mod:shift] Cone of Cold(Rank 1); [mod:ctrl] Cone of Cold; Frost Nova(Rank 1)
```

## Status

Frost set drafted from SpellDump of Syrinx (level 8) and Wolframite (level 80, Mists Classic). At level 8 only Fire Blast, Frostbolt, Fireball, Arcane Missiles, Polymorph and Shoot are learned, so most presses do nothing yet. Each Rank 1 press works as soon as the spell is learned.
