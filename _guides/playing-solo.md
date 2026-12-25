---
title: Playing solo
order: 6
description: "Playing S.O.N.A.R. alone: which submarine to take, what changes with one player and what to watch on your own."
see: ["/submarines/triton/", "/submarines/blackfin/", "/compare/"]
---
The [S-2 Triton](/submarines/triton/) is built for one or two players. Helm, dive control and sonar share [one seat](/stations/super-station/), and torpedoes are aimed and fired from the periscope.

## Triton or Blackfin

{% assign b = site.data.submarines.data | where: "id", "blackfin" | first %}{% assign t = site.data.submarines.data | where: "id", "triton" | first %}
<table class="data"><thead><tr><th></th><th class="n">Triton</th><th class="n">Blackfin</th></tr></thead><tbody><tr><td>Rooms</td><td class="n">{{ t.rooms }}</td><td class="n">{{ b.rooms }}</td></tr><tr><td>Torpedo tubes</td><td class="n">{{ t.torpedo_tubes }}</td><td class="n">{{ b.torpedo_tubes }}</td></tr><tr><td>Engines</td><td class="n">{{ t.engines }}</td><td class="n">{{ b.engines }}</td></tr><tr><td>CO2 filter storage</td><td class="n">{{ t.slots.Filters }}</td><td class="n">{{ b.slots.Filters }}</td></tr><tr><td>Decoy storage</td><td class="n">{{ t.slots.Decoys }}</td><td class="n">{{ b.slots.Decoys }}</td></tr></tbody></table>

Both have the same health, speed and turn rate.

## Air

The Triton has no CO2 filters. A full tank lasts 10 minutes, then it has to come up to about 45 m and raise the snorkel. Filling an empty tank takes 10 seconds.

## What changes with one player

- Only heat causes random faults. Depth and blown fuses do not.
- There are no sabotage missions. They need three players.
- Nobody else can fetch food or fix a burn. A full food bar lasts 11.5 minutes and full stamina 14.5, and a [medkit](/items/medkit/) treats burns and concussions.
