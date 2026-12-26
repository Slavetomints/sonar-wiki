---
title: "Using mines"
seo_title: "How to use mines: types and placement"
group: Combat
order: 21
description: "How to use the four mines in S.O.N.A.R.: damage, blast radius, price and arming time, and where to drop them so a warship sails into them."
card: "What each mine does and where to drop it."
photo: guides/mines
alt: "The four mines side by side"
see: ["/weapons/", "/compare/", "/missions/mined-waters/"]
sources:
  "Lead": [data, sums, code]
  "Which one": [data, code]
  "Where to drop them": [code, data]
  "Clearing enemy mines": [map, code]
---
<div class="scroll"><table class="data"><thead><tr><th>Mine</th><th class="n">Price</th><th class="n">Damage</th><th class="n">Blast</th><th class="n">To sink a frigate</th><th class="n">To sink a carrier</th></tr></thead><tbody>{% for wp in site.weapons %}{% assign w = site.data.weapons.data | where: "id", wp.data_id | first %}{% unless w.max_range %}{% assign a = 1.0 | divided_by: w.damage | ceil %}{% assign b = 2.0 | divided_by: w.damage | ceil %}<tr><td><a href="{{ wp.url | relative_url }}">{{ wp.title }}</a></td><td class="n">{% include coin.html n=w.price %}</td><td class="n">{{ w.damage }}</td><td class="n">{{ w.blast_radius }}</td><td class="n">{{ a }}</td><td class="n">{{ b }}</td></tr>{% endunless %}{% endfor %}</tbody></table></div>

A mine arms 10 seconds after it reaches its depth. An enemy ship inside the blast radius sets it off before that too. Once it is armed, civilian ships also set it off.

Your own submarine does not set it off, but the blast can still hurt you.

## Which one

- **[Rising-5](/weapons/rising-5-mine/)** for surface ships. It waits below and rises when something passes overhead, over an area 75 wide. One sinks a frigate and two sink a carrier, for 100 each.
- **[Juggernaut](/weapons/juggernaut-heavy-mine/)** for enemy submarines.
- **[Sentinel 1](/weapons/sentinel-1-surface-mine/)** floats on the surface.
- **[Naval Mine](/weapons/naval-mine/)** is the cheapest at 62.

## Where to drop them

**On a patrol route.** Warships sail the same loop until something disturbs them. Watch one lap, get to a stretch it has just left and lay the mine there.

**Behind you in a chase.** The ship follows your path.

Get clear first. The Rising-5 blast is 50 wide.

<figure class="shot"><img src="{{ '/assets/img/manual/5.webp' | relative_url }}" alt="Weapon pages of the crew manual" width="1600" height="800" loading="lazy"></figure>

## Clearing enemy mines

A torpedo destroys a mine, and ten of them give the [Safer Seas](/achievements/safer-seas/) achievement. In Open World the west has the most, with 85 in sector A5 and 43 in A4.
