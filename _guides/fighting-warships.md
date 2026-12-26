---
title: "Fighting each warship"
seo_title: "How to sink every warship"
group: Combat
order: 22
description: "How to sink submarines, frigates, destroyers and aircraft carriers in S.O.N.A.R.: health, spotting range, hits needed and when to shoot."
card: "Health, spotting range and the best way to sink each one."
photo: guides/warships
alt: "Enemy warships side by side"
see: ["/units/", "/weapons/", "/guides/aiming-torpedoes/"]
sources:
  "Lead": [data, sums]
  "The safe window": [data, code, sums]
  "What they all do": [code, data]
  "Submarine": [code]
  "Frigate": [data, sums]
  "Destroyer": [data, sums]
  "Aircraft carrier": [data, sums]
  "Catching one on patrol": [code]
---
{% assign list = "Enemy_Submarine,Enemy_Frigate,Enemy_Destroyer,Enemy_AircraftCarrier" | split: "," %}<div class="scroll"><table class="data"><thead><tr><th>Warship</th><th class="n">Health</th><th class="n">Spots you from, at 10% noise</th><th class="n">At 60% noise</th><th class="n">MK-3 hits</th><th class="n">Bounty</th></tr></thead><tbody>{% for id in list %}{% assign p = site.units | where: "data_id", id | first %}{% assign u = site.data.units.data | where: "id", id | first %}<tr><td><a href="{{ p.url | relative_url }}">{{ p.title }}</a></td><td class="n">{{ u.base_health }}</td><td class="n">{{ u.detection_radius | plus: 16.875 | round }}</td><td class="n">{{ u.detection_radius | plus: 101.25 | round }}</td><td class="n">{{ u.base_health | divided_by: 0.66 | ceil }}</td><td class="n">{% include coin.html n=u.base_reward %}</td></tr>{% endfor %}</tbody></table></div>

## The safe window

An [MK-3](/weapons/mk-3-torpedo/) reaches 350. On silent running, with the fans and sonar off, a frigate spots you at 188 when you are stopped and 222 at full throttle. For a carrier it is 212 and 246. Fire from 250 to 330 and you can sink any of them without being seen, which also keeps the 50 XP stealth bonus.

Tag the ship, then look at it through the [periscope](/guides/identifying-ships/). The number under its marker is the distance.

## What they all do

- Most carry eight MK-3s and fire one every 5 to 10 seconds, when you are within 45° of the bow.
- They hold about 245 away while they chase, and turn at 10° a second.
- They turn toward the source of a torpedo that comes close, and never dodge. [Aiming torpedoes](/guides/aiming-torpedoes/) shows how to use that.
- In Missions, one that spots you alerts others within 300. In Open World they fight alone.

## Submarine

The periscope cannot see it underwater. Dive or climb to its depth before you fire.

## Frigate

The most common warship. Two MK-3s from outside 188.

## Destroyer

It has 20% more health than a frigate, but still sinks to two MK-3s. The [Breaker](/weapons/heavy-breaker-torpedo/) needs two as well.

## Aircraft carrier

Four MK-3s. Load four tubes and fire them together. Two [Rising-5 mines](/weapons/rising-5-mine/) on its route also sink it.

## Catching one on patrol

Ships slow down and turn sharply at the corners of their route. Wait near the end of a straight, let it turn, then fire at its bow.
