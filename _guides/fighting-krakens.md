---
title: "Krakens"
seo_title: "How to kill krakens and dodge a charge"
group: Combat
order: 23
description: "How to kill krakens in S.O.N.A.R.: one hit sinks them, how their charge works, how to survive it, and where all 31 live in Open World."
card: "How the charge works, how to survive it and where they live."
photo: guides/krakens
alt: "A kraken in the deep"
see: ["/units/hostile-kraken/", "/items/kraken-egg/", "/map/"]
sources:
  "Lead": [data]
  "The charge": [code, data]
  "Surviving one": [code, data]
  "Staying unseen": [data, code]
  "Where they are": [map, data]
---
Any torpedo or mine kills a kraken in one hit.

## The charge

- It swims at 10, and at 20 when it charges.
- Your submarine does 5, or 10 on overload.
- It turns freely while it charges.
- A charge lasts 20 seconds at most and starts from up to 200 away.
- After a pass it needs 8 seconds, and after a hit 30.

## Surviving one

**Put rock between you.** Terrain cancels a charge. Hug a slope or an island when you cross kraken water.

**Shoot it on the way in.** It comes straight at you.

**Use the gap.** You have 8 seconds after a miss.

## Staying unseen

A kraken notices you from 195 plus your noise, which is 212 when you are quiet. [Staying undetected](/guides/staying-undetected/) has the ways to cut noise. On sonar it shows up as scattered dashes.

## Where they are

{% assign ks = site.data.sectors.data | where_exp: "s", "s.krakens > 0" | sort: "krakens" | reverse %}<table class="data"><thead><tr><th>Sector</th><th class="n">Krakens</th><th class="n">Treasure</th></tr></thead><tbody>{% for s in ks %}<tr><td>{{ s.id }}{% if s.port %}, <a href="{{ '/ports/' | append: s.port_slug | append: '/' | relative_url }}">{{ s.port }}</a>{% endif %}</td><td class="n">{{ s.krakens }}</td><td class="n">{% include coin.html n=s.chest_value %}</td></tr>{% endfor %}</tbody></table>

Most are between 50 and 283 m deep. Two are at 600. Of the 31, 21 can come back after you kill them, with a 50% chance.

They pay no bounty. The same sectors have 13 [Kraken Eggs](/items/kraken-egg/) worth 14,200 each: three each in D4, C5 and E5, two in E4, and one each in E3 and D5.
