---
title: Staying undetected
order: 2
description: "How enemy detection works in S.O.N.A.R., how loud each system is, and the depth and noise that keep a submarine hidden."
see: ["/stations/heat-and-noise/", "/upgrades/soundproofing-i/", "/levels/#mission-xp"]
---
An enemy spots the submarine after four seconds inside its detection radius plus your noise radius. Distance includes depth, so diving works as well as steering away.

## Noise

| Source | Noise | How to cut it |
|---|---|---|
| Engines | 10%, 20% or 30% | Set them to silent running |
| Moving | Up to 20% | Slow down |
| Fans | 20% | Turn them off, and watch the temperature |
| Active sonar | 20% | Use it in short sweeps |
| Recovery tube | 20% | Run it when no enemy is near |
| On the surface | 10% | Dive |
| Alarm | 10% | Fix the fault that set it off |
{:.data}

Every 10% of noise adds about 17 to the distance you can be spotted from. The stealth page of [Diagnostics](/stations/diagnostics/) lists what is making noise.

## Safe distance

{% assign list = "Enemy_Submarine,Enemy_Frigate,Enemy_Destroyer,Enemy_AircraftCarrier,Enemy_GiantKraken" | split: "," %}
<table class="data"><thead><tr><th>Enemy</th><th class="n">At 10% noise</th><th class="n">At 60% noise</th><th class="n">At 100% noise</th></tr></thead><tbody>{% for id in list %}{% assign p = site.units | where: "data_id", id | first %}{% assign u = site.data.units.data | where: "id", id | first %}<tr><td><a href="{{ p.url | relative_url }}">{{ p.title }}</a></td><td class="n">{{ u.detection_radius | plus: 16.875 | ceil }}</td><td class="n">{{ u.detection_radius | plus: 101.25 | ceil }}</td><td class="n">{{ u.detection_radius | plus: 168.75 | ceil }}</td></tr>{% endfor %}</tbody></table>

Against surface ships, a depth greater than these numbers is safe even directly underneath. The [open world map](/map/) draws the circles for any depth and noise.

## Heat

With the fans off the submarine warms up. Fires and blown fuses start once it is warm, and are over five times as likely once it is hot. Turn the fans back on when no enemy is close.

## After being spotted

- An enemy that spots you alerts others within 300.
- It fires a torpedo every 5 to 10 seconds, when you are within 45° of its bow.
- Staying out of range for 12 seconds makes it lose you. It keeps chasing for up to 60 seconds.
- [Decoys](/items/decoy/) draw torpedoes away for 40 seconds. The Triton cannot store them.
- Finishing a mission without being spotted gives 50 extra XP.
