---
title: Playing solo
seo_title: "Solo guide: playing the Triton alone"
group: Start here
order: 2
description: "How to play S.O.N.A.R. solo in the Triton: what to do before you leave, how to attack and escape alone, and which missions to start with."
card: "Running the Triton alone: chores, attacking, escaping and what to play first."
photo: plans/triton-side
alt: "The S-2 Triton from the side"
see: ["/submarines/triton/", "/guides/aiming-torpedoes/", "/guides/escaping/", "/guides/upgrade-order/"]
sources:
  "Lead": [code]
  "Before you leave": [data]
  "The clock": [data, code, sums]
  "Attacking": [code, data]
  "Getting away": [code, data]
  "Repairs": [code]
  "What to play first": [map, data]
  "Why not the Blackfin": [data]
---
Take the [S-2 Triton](/submarines/triton/). Helm, depth and sonar are in [one seat](/stations/super-station/), and torpedoes are aimed and fired from the [periscope](/stations/periscope/).

## Before you leave

1. Load all four tubes.
2. Fill the engine.
3. Fill the air tank with the [snorkel](/stations/snorkel/). It starts at 40%.
4. Eat, and sleep if you need to.

## The clock

| Chore | Every | Takes |
|---|---|---|
| Fill the air tank, at 45 m or less | 9 min | 10 s |
| Eat | 11 min | A bite |
| Sleep or drink a [coffee](/items/coffee/) | 14 min | 30 s for a full sleep |
| Refuel with two [cans](/items/fuel-can/) | 14 min at cruise | |
{:.data}

Do the other three when you come up for air. When you leave the seat the submarine stops turning and diving but keeps sailing, so stop it first. The engine burns fuel even when you are stopped.

<figure class="shot"><img src="{{ '/assets/img/manual/8.webp' | relative_url }}" alt="Air and fuel pages of the crew manual" width="1600" height="800" loading="lazy"></figure>

## Attacking

1. Find the ship on [sonar](/guides/reading-sonar/) and tag it.
2. Get in front of its route at periscope depth, and stop.
3. Switch the sonar off and keep the ship in the periscope's view, or it disappears.
4. Wait until the distance under its marker in the periscope is [between 250 and 330](/guides/fighting-warships/#the-safe-window).
5. Put the crosshair on the [tip of the bow](/guides/aiming-torpedoes/) while the ship stays highlighted. Fire two.
6. Dive and move.

Two MK-3s sink a submarine, frigate or destroyer. A carrier takes four.

Fight one ship at a time. In Missions a warship that spots you calls in others.

## Getting away

The Triton cannot store [decoys](/items/decoy/). When the torpedo alarm starts to beep, get in the seat and [dive at full speed](/guides/escaping/). Check the air tank before a fight.

## Repairs

With one player on board, only heat causes random faults. Depth and blown fuses do not. Keep the fans on when no enemy is near.

After a hit, get clear, then repair in [the usual order](/guides/damage-control/): fire, leaks, fuses, pumps. Alone on board, flooding never sinks you past 100 m, and the Control Room fuse on the Triton never blows.

## What to play first

- [Hit and Sunk](/missions/hit-and-sunk/): one frigate.
- [Underwatch](/missions/underwatch/), [Low Profile](/missions/low-profile/) and [Experimental Recovery](/missions/experimental-recovery/), all very easy.
- [Open World](/guides/first-100000-coins/): no time limit, and the fights are optional.

Leave the escort missions for later. Sabotage missions need three players, so you will not get one.

In Open World, [Hull Armor I and High-Pressure Welds I](/guides/upgrade-order/) come first. [Soundproofing I](/upgrades/soundproofing-i/) is a good third.

## Why not the Blackfin

{% assign b = site.data.submarines.data | where: "id", "blackfin" | first %}{% assign t = site.data.submarines.data | where: "id", "triton" | first %}
<table class="data"><thead><tr><th></th><th class="n">Triton</th><th class="n">Blackfin</th></tr></thead><tbody><tr><td>Rooms</td><td class="n">{{ t.rooms }}</td><td class="n">{{ b.rooms }}</td></tr><tr><td>Torpedo tubes</td><td class="n">{{ t.torpedo_tubes }}</td><td class="n">{{ b.torpedo_tubes }}</td></tr><tr><td>Engines</td><td class="n">{{ t.engines }}</td><td class="n">{{ b.engines }}</td></tr><tr><td>CO2 filter storage</td><td class="n">{{ t.slots.Filters }}</td><td class="n">{{ b.slots.Filters }}</td></tr><tr><td>Decoy storage</td><td class="n">{{ t.slots.Decoys }}</td><td class="n">{{ b.slots.Decoys }}</td></tr></tbody></table>

Both have the same speed and turn rate. The [Blackfin](/submarines/blackfin/) spreads its stations over 15 rooms.
