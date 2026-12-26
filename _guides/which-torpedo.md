---
title: "Which torpedo to buy"
seo_title: "Best torpedo to buy: cost per kill"
group: Combat
order: 20
description: "The best torpedo for each target in S.O.N.A.R.: hits needed, cost per kill, range and speed of the MK-3, Breaker, MK-9 and Seeker-2."
card: "Hits needed and cost per kill for all four torpedoes."
photo: guides/torpedoes
alt: "The four torpedoes side by side"
see: ["/weapons/", "/compare/", "/units/"]
sources:
  "Cost to sink": [data, sums]
  "MK-3": [data]
  "Heavy \"Breaker\"": [data, sums]
  "MK-9": [data, sums]
  "Seeker-2": [data, code]
  "In Deathmatch": [code]
---
Buy [MK-3s](/weapons/mk-3-torpedo/) for almost everything. Carry a few [Breakers](/weapons/heavy-breaker-torpedo/) for carriers and bases.

## Cost to sink

{% assign us = "Enemy_Submarine,Enemy_Frigate,Enemy_Destroyer,Enemy_AircraftCarrier" | split: "," %}
<div class="scroll"><table class="data"><thead><tr><th>Target</th><th class="n">MK-3</th><th class="n">Breaker</th><th class="n">MK-9</th><th class="n">Seeker-2</th></tr></thead><tbody>{% for id in us %}{% assign u = site.data.units.data | where: "id", id | first %}{% assign p = site.units | where: "data_id", id | first %}<tr><td><a href="{{ p.url | relative_url }}">{{ p.title }}</a></td>{% for wid in (1..4) %}{% assign key = "Torpedo" | append: wid %}{% assign w = site.data.weapons.data | where: "id", key | first %}{% assign h = u.base_health | divided_by: w.damage | ceil %}<td class="n">{{ h }} hit{% if h > 1 %}s{% endif %}, {% assign c = h | times: w.price %}{% include coin.html n=c %}</td>{% endfor %}</tr>{% endfor %}</tbody></table></div>

[Underwater bases](/units/underwater-base/) have the same health as a carrier. [Krakens](/units/hostile-kraken/) die to one hit from anything.

## MK-3

The cheapest torpedo, with a range of 350.

## Heavy "Breaker"

The cheapest per kill against submarines, frigates and carriers, but it only reaches 180. Frigates and destroyers usually spot you before you are that close. Use it on bases.

## MK-9

Speed 20 instead of 15, and 50 more range. It needs as many hits as the MK-3 against everything except carriers and bases, at 75% more each.

## Seeker-2

Turns 30° a second and homes in on enemies within 60, up to 45° either side of its nose.

On the Triton, fire it with no target highlighted. With one highlighted it only follows the target's depth and stops steering sideways.

## In Deathmatch

Every torpedo homes in Deathmatch, not only the Seeker-2. The others turn much slower.
