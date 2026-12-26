---
title: Damage control
seo_title: "Damage control: fires, leaks and fuses"
group: Start here
order: 4
description: "Which tool fixes which fault in S.O.N.A.R., how long repairs take, what to fix first and how a submarine is lost."
card: "Which tool fixes what, and what to fix first."
photo: press/leaks
alt: "Two crew members in a flooding corridor with pipes bursting"
see: ["/stations/diagnostics/", "/values/#faults", "/stations/heat-and-noise/"]
sources:
  "What fixes what": [data, code]
  "Order": [code, data, sums]
  "Losing the submarine": [code, data]
  "What a hit does": [code, data, sums]
  "Fewer faults": [code, data]
---
[Diagnostics](/stations/diagnostics/) names the room and type of every fault.

## What fixes what

| Fault | Tool | Full repair |
|---|---|---|
| [Fire](/stations/fire/) | [Fire extinguisher](/items/fire-extinguisher/) | 2.5 s |
| [Hull breach](/stations/hull-breach/) | [Blowtorch](/items/blowtorch/) | 2.5 s |
| [Pipe leak](/stations/pipe-leak/) | [Wrench](/items/wrench/) | 5 s |
| [Blown fuse](/stations/fuses/) | [Fuse](/items/fuse/) | Replace it |
| [Flooding](/stations/flooding/) | The room's water pump | 4% per second |
{:.data}

<figure class="shot"><img src="{{ '/assets/img/manual/10.webp' | relative_url }}" alt="Leak repair pages of the crew manual" width="1600" height="800" loading="lazy"></figure>

## Order

1. Fires. After 10 seconds each one has a 10% chance to spread every second. Water on the floor puts out every fire in the room.
2. Leaks. One leak fills a small room like the galley in under two minutes. The engine room takes 20.
3. Fuses. Two or more blown fuses start fires, and five or more start them over five times as often.
4. Pump out the water. A full room takes 25 seconds. Flooding makes the submarine sink, but a player alone on board never sinks past 100 m because of it.

## Losing the submarine

The submarine has no health of its own. Hits cause faults, and these end the trip:

- More than 20 faults at once, or 15 in Deathmatch.
- Going below the hull limit: 1,400 m, or 400 m in Open World before [High-Pressure Welds](/upgrades/high-pressure-welds-i/).
- 95% of the submarine under water.
- 60 seconds without air.
- Every engine dry and no fuel cans left.

## What a hit does

| Hit by | Faults, on average |
|---|---|
| Any torpedo, a kraken or a hard collision | 4 to 5 |
| [Naval Mine](/weapons/naval-mine/) or a medium collision | 3 |
| A scrape | 2 |
{:.data}

With no repairs, about five torpedoes sink you. A new Open World submarine takes 20% more faults, and [Hull Armor II](/upgrades/hull-armor-ii/) takes 25% off.

## Fewer faults

<figure class="shot small"><img src="{{ '/assets/img/posters/this-is-fine.webp' | relative_url }}" alt="In-game poster of a sailor dog in a burning control room saying this is fine" width="512" height="512" loading="lazy"></figure>

- Keep the fans on when no enemy is near. Heat causes fires and blown fuses.
- Overload counts as a hot submarine for as long as an engine is set to it.
- Stay above half of the maximum depth, 700 m in Missions. Leaks get more common below it, and five times as common below three quarters.
- With one player on the submarine, only heat causes random faults. In [Deathmatch](/modes/deathmatch/) there are none.
