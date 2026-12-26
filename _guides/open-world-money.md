---
title: Earning coins in Open World
seo_title: "How to earn coins in Open World"
group: Open World
order: 30
description: "What pays best in S.O.N.A.R. Open World: bounties per ship, treasure values, the richest sectors and what to buy first."
card: "What pays best, where it is and what to buy first."
photo: items/tile-treasure
alt: "A corsair chest between two minerals"
see: ["/map/", "/treasure/", "/upgrades/"]
sources:
  "Lead": [data, code]
  "Bounties": [data, code, sums]
  "Treasure": [data, map]
  "Sectors": [map, data, sums]
  "Useful first upgrades": [data]
---
A new save has 10,000 coins. Coins come from sinking enemies and from selling treasure at a [port](/ports/).

## Bounties

{% assign us = site.data.units.data | where_exp: "u", "u.base_reward" | sort: "base_reward" | reverse %}
<table class="data"><thead><tr><th>Target</th><th class="n">Bounty</th><th>Cheapest way to sink it</th><th class="n">Ammo cost</th></tr></thead><tbody>{% for u in us %}{% assign p = site.units | where: "data_id", u.id | first %}{% assign best = 999999 %}{% assign name = "" %}{% for wp in site.weapons %}{% assign w = site.data.weapons.data | where: "id", wp.data_id | first %}{% if w.max_range %}{% assign h = u.base_health | divided_by: w.damage | ceil %}{% assign c = h | times: w.price %}{% if c < best %}{% assign best = c %}{% capture name %}{{ h }} × <a href="{{ wp.url | relative_url }}">{{ wp.title }}</a>{% endcapture %}{% endif %}{% endif %}{% endfor %}<tr><td><a href="{{ p.url | relative_url }}">{{ p.title }}</a></td><td class="n">{% include coin.html n=u.base_reward %}</td><td>{{ name }}</td><td class="n">{% include coin.html n=best %}</td></tr>{% endfor %}</tbody></table>

Torpedoes only. Mines can be cheaper, but the target has to reach them. Bounties drop to 85% once every upgrade is owned.

Of the 174 warships, 42 can come back when you load the save again, with a 50% chance. They pay their bounty again. Treasure does not come back.

## Treasure

Chests and barrels sell for 11,300. A [Kraken Egg](/items/kraken-egg/) is worth the most at 14,200, and most minerals are worth 4,600 to 7,300. The [recovery tube](/stations/recovery-tube/) picks them up.

<figure class="shot"><img src="{{ '/assets/img/manual/3.webp' | relative_url }}" alt="Treasure recovery pages of the crew manual" width="1600" height="800" loading="lazy"></figure>

## Sectors

{% assign rich = site.data.sectors.data | sort: "chest_value" | reverse %}
The five sectors with the most treasure:

<table class="data"><thead><tr><th>Sector</th><th class="n">Treasure</th><th class="n">Warships</th><th class="n">Krakens</th></tr></thead><tbody>{% for s in rich limit: 5 %}<tr><td>{{ s.id }}{% if s.port %}, <a href="{{ '/ports/' | append: s.port_slug | append: '/' | relative_url }}">{{ s.port }}</a>{% endif %}</td><td class="n">{% include coin.html n=s.chest_value %}</td><td class="n">{{ s.warships }}</td><td class="n">{{ s.krakens }}</td></tr>{% endfor %}</tbody></table>

{% assign fight = site.data.sectors.data | sort: "bounty" | reverse %}
The five with the most in bounties:

<table class="data"><thead><tr><th>Sector</th><th class="n">Bounties</th><th class="n">Warships</th><th class="n">Bases</th></tr></thead><tbody>{% for s in fight limit: 5 %}<tr><td>{{ s.id }}{% if s.port %}, <a href="{{ '/ports/' | append: s.port_slug | append: '/' | relative_url }}">{{ s.port }}</a>{% endif %}</td><td class="n">{% include coin.html n=s.bounty %}</td><td class="n">{{ s.warships }}</td><td class="n">{{ s.bases }}</td></tr>{% endfor %}</tbody></table>

The south-east has the most krakens. They pay nothing.

## Useful first upgrades

- [High-Pressure Welds I](/upgrades/high-pressure-welds-i/) moves the hull limit from 400 m to 800 m.
- [Hull Armor I](/upgrades/hull-armor-i/) removes the 20% extra damage a new Open World submarine takes.
- [Soundproofing I](/upgrades/soundproofing-i/) cuts the distance your noise carries by 15%.
- [Expanded Torpedo Arsenal](/upgrades/expanded-torpedo-arsenal/) doubles the Blackfin's tubes and ammo storage.

The [upgrades page](/upgrades/) has every price and a checklist.
