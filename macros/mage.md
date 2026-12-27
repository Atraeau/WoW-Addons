# Mage macros (WoW Forever)

Syrinx's frost set, built for pulling big packs and killing them with AoE (Frost Nova, Blizzard, Cone of Cold, Arcane Explosion). It follows Wolframite's keys on Mists Classic (Grobbulus) where that still makes sense.

Every combat ability has a press, including the Fire and Arcane talents a frost build cannot reach (they do nothing until learned), so the same macros cover other specs. The Ctrl presses stay on lower ranks and frost abilities; the other-spec talents are on Ctrl+Shift and Shift.

## Rules

- Keys are 1 to 0 and Q only, like the warrior and paladin sets.
- A spell Wolframite had that Syrinx can also cast stays on Wolframite's key and modifier (years of muscle memory).
- Unmodified press is the primary ability. `[mod:ctrl]` is the secondary. Ctrl+Shift (`[mod:ctrl,mod:shift]`, first in the line) is for situational abilities and other-spec talents. Shift alone on key 0 holds the one that did not fit.
- Downranks are `Spell(Rank 1)`: the cheapest version, for when the effect matters and the damage does not (a snare, a slow, a root, tagging a mob). Forever keeps ranks, so this works here.
- Every ability used in combat gets a press, including talents and spells not yet learned (a press does nothing until then). Buffs set up before a fight (armors, Arcane Intellect, Amplify and Dampen Magic), conjures, Slow Fall, Walk on Air and Read Leyline are clicked.
- A macro body is 255 characters at most. Names are 16 characters or fewer; use the `?` icon so `#showtooltip` picks the icon.
- Character macros on Syrinx. Every name starts with M.

## Layout

| Key | Plain | Ctrl | Ctrl+Shift | Wolframite (plain / Ctrl) |
|---|---|---|---|---|
| 1 | Ice Lance | Arcane Missiles (Arcane Power if talented) | Arcane Blast | Arcane Missiles / Arcane Power |
| 2 | Frostbolt | Frostbolt, Rank 1 | Cold Snap | Arcane Blast / Icy Veins |
| 3 | Cone of Cold | Ice Block | Fire Ward | Spellsteal / Ice Block |
| 4 | Blizzard | Blizzard, Rank 1 | Frost Ward | same |
| 5 | Counterspell | Polymorph | Arcane Wrath | same |
| 6 | Fire Blast | Fireball | Scorch | Fire Blast / Mirror Image |
| 7 | Ice Barrier | Presence of Mind | Mana Shield | same |
| 8 | Arcane Explosion | Arcane Explosion, Rank 1 | Blast Wave | Arcane Explosion / Berserking |
| 9 | Blink | Evocation | | same |
| 0 | Flamestrike | Shoot (wand) | (Shift: Pyroblast) | same |
| Q | Frost Nova, Rank 1 | Remove Lesser Curse (Combustion if talented) | Cone of Cold, Rank 1 | Frost Nova, Rank 1 / Combustion |

- Ctrl+2: Frostbolt Rank 1 is the cheap snare for kiting and for pulling a mob into the pack.
- Ctrl+4: Blizzard Rank 1 tags the pack and slows it (with the slowing talent) for little mana. Plain Blizzard does the killing.
- Ctrl+8: Arcane Explosion Rank 1 finishes off low mobs cheaply.
- Q: Frost Nova Rank 1 roots for the same time as the top rank and costs less, as on Wolframite. Ctrl+Shift+Q is the cheap slow, Cone of Cold Rank 1.
- 3: Cone of Cold, in Spellsteal's place. Remove Lesser Curse is mostly cast through Decursive, so it is on Ctrl+Q.
- 1: Ice Lance, for shatter hits on frozen targets and for casting on the move. Arcane Missiles is not used, so it gave up plain 1 to Ice Lance and is on Ctrl+1.
- Ctrl+Shift+2: Cold Snap resets Frost Nova, Cone of Cold, Ice Barrier and Ice Block when a pull goes wrong.
- 6: Fire Blast, as on Wolframite. Ctrl+6 is Fireball for mobs immune to Frost.

## Talent abilities

| Talent | Tree | Press |
|---|---|---|
| Ice Lance | Frost | 1 |
| Cold Snap | Frost | Ctrl+Shift+2 |
| Ice Block | Frost | Ctrl+3 |
| Ice Barrier | Frost (bottom) | 7 |
| Presence of Mind | Arcane | Ctrl+7 (a frost build can reach it) |
| Arcane Blast | Arcane | Ctrl+Shift+1 (the leveling build takes it at 55) |
| Arcane Wrath | Arcane | Ctrl+Shift+5 |
| Arcane Power | Arcane | Ctrl+1 |
| Blast Wave | Fire | Ctrl+Shift+8 |
| Combustion | Fire | Ctrl+Q |
| Pyroblast | Fire | Shift+0 (Windows swallows Ctrl+Shift+0) |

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

### Dire Maul East lashers (Frost/Fire Flamestrike hybrid, Frost 31 / Fire 20)

A respec for farming the Whip Lasher packs in the Warpwood Quarter at level 55–60, with Herbalism 280 or more (the herbs are much of the value). It follows the vanilla Nostalrius lasher guide: burst each pack with Frost Nova, Flamestrike and Cone of Cold, then finish with Arcane Explosion. Flamestrike crits start Ignites. Forever weakened the slows the Blizzard kite relies on (Improved Blizzard slows 15/25/40%, down from 30/50/65%, and Cone of Cold's bigger slow reaches only the first 4 targets), so a burst that does not need slows suits it better.

| Tree | Row | Picks | Why |
|---|---|---|---|
| Frost | 1 | Precision 3, Frost Warding 2 | Fewer resists (the guide's Elemental Precision); bigger Ice Barrier |
| Frost | 2 | Improved Frost Nova 2, Permafrost 3, Ice Shards 5 | More Novas; bigger Cone of Cold crits |
| Frost | 3 | Frost Channeling 3, Ice Lance | Mana; Ice Lance opens Fingers of Frost |
| Frost | 4 | Arctic Reach 2, Ice Block, Shatter 3 | Bigger Nova and Cone of Cold; more crits on the frozen pack |
| Frost | 5 | Improved Cone of Cold 3, Cold Snap, Fingers of Frost 1 | A second Nova; a spell that treats the pack as frozen |
| Frost | 7 | Ice Barrier | |
| Fire | 1 | Incineration 5 | Opens row 2 |
| Fire | 2 | Ignite 5, Flame Throwing 2 | Flamestrike crits burn; cast from further back |
| Fire | 3 | Improved Flamestrike 3, Burning Soul 3 | +15% Flamestrike crit; no lost cast time when hit |
| Fire | 4 | Master of Elements 2 | Mana back on Fire and Frost crits |

No Arcane Concentration and no Improved Blizzard. Blast Wave (Frost 30 / Fire 21, no Ice Barrier) hits harder but is less safe solo.

Per pack (about 7 to 10 lashers):
1. Full health and mana, buffs up (Dampen Magic against their shadow attacks), a mana gem ready.
2. Pull and let them bunch, Frost Nova.
3. Step back out of melee but inside Cone of Cold range.
4. Flamestrike the pack, with Cone of Cold timed to land as it hits.
5. Spam Arcane Explosion to finish. Cold Snap for a second Nova if it goes wrong; Ice Block, Blink.

Avoid the elite lashers (Phase Lasher, Fel Lash, Death Lash). The guide wanted at least 2,000 health and 3,500 mana at level 52, and says at 60 any normal spec kills them. Gold claims (60–100 an hour with Herbalism; 100–200 an hour for jump runs) are unverified. The Forever guides do not cover this hybrid; it is the vanilla build mapped onto Forever's tree. This spec would get its own macro set, with Flamestrike on a plain press.

Sources:
- Leveling (November 2026): [Method](https://www.method.gg/wow-forever/class-guides/frost-mage/talents), [ConquestCapped leveling](https://conquestcapped.com/guides/wow-forever/wow-forever-mage-leveling/), [GrindClassic](https://grindclassic.com/wow-forever/leveling/mage/frost/), [Mobalytics duos](https://mobalytics.gg/wow-forever/profile/whiter/tier-lists/best-leveling-duos-in-wow-forever-duo-tier-list), [MMOGAH duos](https://www.mmogah.com/news/wow-forever/wow-forever-duo-leveling-tier-list-best-class-combos-for-pve-pvp).
- Dire Maul East: [Nostalrius lasher guide (vanilla 1.12, 2016)](https://forum.nostalrius.org/viewtopic.php?f=44&t=39781), [WarcraftMaps (Forever)](https://warcraftmaps.com/gold/farms/mage-dire-maul-east-lashers), [RankedBoost (Forever)](https://rankedboost.com/world-of-warcraft/forever/gold-farming/mage/), [NoobToBoss (Classic)](https://noobtoboss.com/wow-classic-mage-gold-farming-guide/).

## Macros

### M1 Ice Lance
```
#showtooltip
/cast [mod:ctrl,mod:shift] Arcane Blast; [mod:ctrl,known:Arcane Power] Arcane Power; [mod:ctrl] Arcane Missiles; Ice Lance
```

### M2 Frostbolt
```
#showtooltip
/cast [mod:ctrl,mod:shift] Cold Snap; [mod:ctrl] Frostbolt(Rank 1); Frostbolt
```

### M3 Decurse
```
#showtooltip
/cast [mod:ctrl,mod:shift] Fire Ward; [mod:ctrl] Ice Block; Cone of Cold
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
/cast [mod:ctrl,mod:shift] Arcane Wrath; [mod:ctrl] Polymorph; Counterspell
```

### M6 Fireball
```
#showtooltip
/cast [mod:ctrl,mod:shift] Scorch; [mod:ctrl] Fireball; Fire Blast
```

### M7 Barrier
```
#showtooltip
/cast [mod:ctrl,mod:shift] Mana Shield; [mod:ctrl] Presence of Mind; Ice Barrier
```

### M8 Explosion
```
#showtooltip
/cast [mod:ctrl,mod:shift] Blast Wave; [mod:ctrl] Arcane Explosion(Rank 1); Arcane Explosion
```

### M9 Blink
```
#showtooltip
/cast [mod:ctrl] Evocation; Blink
```

### M10 Flamestrike
```
#showtooltip
/cast [mod:shift] Pyroblast; [mod:ctrl] Shoot; Flamestrike
```

### MQ Nova
```
#showtooltip
/cast [mod:ctrl,mod:shift] Cone of Cold(Rank 1); [mod:ctrl,known:Combustion] Combustion; [mod:ctrl,@mouseover,help,nodead][mod:ctrl] Remove Lesser Curse; Frost Nova(Rank 1)
```

## Status

Frost set drafted from SpellDump of Syrinx (level 8) and Wolframite (level 80, Mists Classic). At level 8 only Fire Blast, Frostbolt, Fireball, Arcane Missiles, Polymorph and Shoot are learned, so most presses do nothing yet. Each Rank 1 press works as soon as the spell is learned.
