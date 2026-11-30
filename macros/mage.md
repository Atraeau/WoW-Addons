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

## Talent builds

Both builds come from Syrinx's SpellDump of Forever's talent trees, which differ from vanilla: Frost has Ice Lance, Fingers of Frost and Winter's Chill, and Ice Barrier is at the bottom. Assumed: 5 points open each row and the level cap is 60. The dump has no prerequisite arrows, so if an arrow blocks a pick in game, swap it with the next pick in the same row.

### Frost leveling (Frost 33 / Arcane 18)

Single target until Blizzard comes in at about level 20. Packs from about 30, with Ice Barrier at 40. After 40 the points go to Arcane for mana (Arcane Concentration first), the same split as GrindClassic's Forever build. Mana is what limits solo grinding and duo damage, more than a little extra Frost damage.

| Level | Talent | Why |
|---|---|---|
| 10–14 | Improved Frostbolt 5/5 | Faster Frostbolt for single-target questing |
| 15–16 | Improved Frost Nova 2/2 | Nova back sooner, for gathering packs |
| 17–19 | Frostbite 3/3 | Chills can freeze targets: safety and shatters |
| 20–22 | Improved Blizzard 3/3 | Blizzard slows the pack: the core of AoE |
| 23 | Ice Lance | Damage on the move, triple damage on frozen targets |
| 24–26 | Frost Channeling 3/3 | Cheaper Frost spells, more pulls per drink |
| 27 | Ice Block | Escape when a pull goes wrong |
| 28–30 | Precision 3/3 | Fewer resisted Frost Novas on big packs |
| 31–32 | Arctic Reach 2/2 | Bigger Nova and Cone of Cold, longer Blizzard range |
| 33–35 | Shatter 3/3 | More crits on frozen targets |
| 36 | Cold Snap | A second Nova or Ice Block |
| 37–38 | Fingers of Frost 2/2 | Free shatter windows |
| 39 | Improved Cone of Cold 1/3 | Reaches 30 points for the bottom row |
| 40 | Ice Barrier | Absorb shield, +15% Frost damage, no pushback |
| 41–43 | Arcane Resilience 3/3 | Armor from Intellect (Arcane row 1) |
| 44–45 | Wand Specialization 2/2 | Finish mobs without spending mana |
| 46–50 | Arcane Concentration 5/5 | Clearcasting: free damage spells |
| 51–52 | Missile Barrage 2/2 | Frostbolt procs free, faster Arcane Missiles |
| 53–54 | Arcane Subtlety 2/2 | Lower target resistances, less Arcane threat |
| 55 | Arcane Blast | Reaches 15 Arcane points for row 4 |
| 56–58 | Arcane Meditation 3/3 | Mana regeneration while casting |
| 59–60 | Improved Cone of Cold 3/3 | Frost 33 |

Swaps:
- Mobs above your level: take Precision at 15–17, before Improved Frost Nova.
- Mostly solo AoE: drop Frostbite. Its random freezes split a pack you are kiting (ConquestCapped's AoE build skips it). Mostly questing or duo: keep it.
- Ice Shards: the questing guides take it at 15–28. To fit it, drop Frostbite (and Permafrost, which this order leaves out).

Pack loop: gather 3–6 mobs (Frostbolt Rank 1 tags cheaply), Frost Nova when they stack on you, step back, Blizzard, Cone of Cold as they arrive, Nova again, finish with Blizzard or Arcane Explosion. Ice Lance anything frozen. Bad pull: Cold Snap for a second Nova, Blink, Ice Block.

To check at 24: ConquestCapped lists a Frost Blast slow from level 24. If the trainer has it, it needs a press.

### Duo with a druid

The guides rate Mage + Druid as middling (B tier, "situational"), but it plays safely: from level 20 the bear gathers and holds packs while the mage casts Blizzard.

- Threat is the mage's problem: Frost Channeling cuts Frost threat by 30%, so keep it at 24–26.
- Frost Nova only once the pack is stacked on the bear, so mobs are not rooted out of Swipe.
- The mage brings water for both, Arcane Intellect, Polymorph for an extra mob, and Amplify Magic on the druid for bigger heals. The druid brings heals, Innervate, Mark of the Wild and Thorns.
- Frostbite is fine here: frozen mobs on the bear do no harm.

### Dire Maul solo (Frost/Fire, Frost 31 / Fire 20)

A respec for level 55–60 farming. Ignite only comes from Fire crits, so the Fire half is built around Scorch: Incineration adds Scorch crit, Improved Scorch stacks Fire vulnerability (+3% per stack, up to 5), and each crit starts an Ignite.

| Tree | Row | Picks |
|---|---|---|
| Frost | 1 | Precision 3, Improved Frostbolt 2 |
| Frost | 2 | Improved Frost Nova 2, Permafrost 3, Frostbite 3 |
| Frost | 3 | Improved Blizzard 3, Frost Channeling 3, Ice Lance |
| Frost | 4 | Arctic Reach 2, Ice Block, Shatter 3 |
| Frost | 5 | Improved Cone of Cold 3, Cold Snap |
| Frost | 7 | Ice Barrier |
| Fire | 1 | Incineration 5 |
| Fire | 2 | Ignite 5 |
| Fire | 3 | Burning Soul 3, Improved Flamestrike 2 (or Flame Throwing 2 if Flamestrike sees little use) |
| Fire | 4 | Improved Scorch 3, Master of Elements 2 |

The alternative is Frost 30 / Fire 21: Blast Wave instead of Ice Barrier. That deals more damage but is less safe solo.

None of the Forever guides cover a Frost/Fire hybrid or Dire Maul farming; this one is our own. Method's max-level "Dungeon AoE + ST Blend" uses Arcane Concentration, Missile Barrage, Incineration and Improved Cone of Cold instead.

Sources (November 2026): [Method](https://www.method.gg/wow-forever/class-guides/frost-mage/talents), [ConquestCapped leveling](https://conquestcapped.com/guides/wow-forever/wow-forever-mage-leveling/), [GrindClassic](https://grindclassic.com/wow-forever/leveling/mage/frost/), [Mobalytics duos](https://mobalytics.gg/wow-forever/profile/whiter/tier-lists/best-leveling-duos-in-wow-forever-duo-tier-list), [MMOGAH duos](https://www.mmogah.com/news/wow-forever/wow-forever-duo-leveling-tier-list-best-class-combos-for-pve-pvp).

- Single target (elites, bosses): Scorch to 5 vulnerability stacks, then alternate Scorch and Fire Blast. Frost Nova and Ice Lance if it closes in.
- Packs: the Frost pack loop, with Flamestrike crits igniting on the vulnerability stacks.
- Scorch is a Ctrl+Shift press in the leveling set, which is awkward to cast five times in a row. This spec gets its own macro set, with Scorch on a plain or Ctrl press.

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
