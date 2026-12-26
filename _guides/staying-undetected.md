---
title: Staying undetected
seo_title: "Staying undetected: noise and detection"
group: Start here
order: 3
description: "How enemy detection works in S.O.N.A.R., how loud each system is, and the depth and noise that keep a submarine hidden."
card: "How far enemies can hear you and what to turn off."
photo: press/navigation-screen
alt: "The navigation screen with a contact near the submarine"
see: ["/stations/heat-and-noise/", "/upgrades/soundproofing-i/", "/levels/#mission-xp"]
sources:
  "Lead": [code, data]
  "Noise": [data, code]
  "Safe distance": [data, sums]
  "Heat": [code, data, sums]
  "After being spotted": [code, data]
---
An alarm sounds all over the submarine each time an enemy spots you. That happens after four seconds inside its detection radius plus your noise radius. Distance includes depth, so diving works as well as steering away.

## Noise

| Source | Noise | How to cut it |
|---|---|---|
| Engines | 10%, 20% or 30% | Set them to silent running. They are this loud even when you are not moving |
| Moving | Up to 20% | Slow down. Full throttle is 20% at every engine setting |
| Fans | 20% | Turn them off, and watch the temperature |
| Active sonar | 20% | Use it in short sweeps |
| Recovery tube | 20% | Run it when no enemy is near |
| On the surface | 10% | Dive |
| Alarm | 10% | Switch it off with the button at Diagnostics |
{:.data}

Every 10% of noise adds about 17 to the distance you can be spotted from. The stealth page of [Diagnostics](/stations/diagnostics/) lists what is making noise. On the Blackfin, switching one engine off halves the engine noise, and also the speed and the power.

<figure class="shot"><img src="{{ '/assets/img/manual/6.webp' | relative_url }}" alt="Silent running pages of the crew manual" width="1600" height="800" loading="lazy"></figure>

## Safe distance

{% assign list = "Enemy_Submarine,Enemy_Frigate,Enemy_Destroyer,Enemy_AircraftCarrier,Enemy_GiantKraken" | split: "," %}
<table class="data"><thead><tr><th>Enemy</th><th class="n">At 10% noise</th><th class="n">At 60% noise</th><th class="n">At 100% noise</th></tr></thead><tbody>{% for id in list %}{% assign p = site.units | where: "data_id", id | first %}{% assign u = site.data.units.data | where: "id", id | first %}<tr><td><a href="{{ p.url | relative_url }}">{{ p.title }}</a></td><td class="n">{{ u.detection_radius | plus: 16.875 | ceil }}</td><td class="n">{{ u.detection_radius | plus: 101.25 | ceil }}</td><td class="n">{{ u.detection_radius | plus: 168.75 | ceil }}</td></tr>{% endfor %}</tbody></table>

Against surface ships, a depth greater than these numbers is safe even directly underneath. The [open world map](/map/) draws the circles for any depth and noise.

## Heat

| With every fan off | |
|---|---|
| For the first 75 seconds | No extra faults |
| After 75 seconds, warm | A fire every 18 minutes and a blown fuse every 15, on average |
| After two and a half minutes, hot | A fire every 3 minutes and a blown fuse every 3 |
{:.data}

Each deck heats up on its own, and the hotter one counts. One fan off out of three is enough to make a deck warm after a few minutes. With every fan back on, a warm submarine cools down in about 40 seconds.

## After being spotted

- In Missions, an enemy that spots you alerts others within 300. In Open World they do not call for help.
- It fires a torpedo every 5 to 10 seconds, when you are within 45° of its bow.
- Staying out of range for 12 seconds makes it lose you. It keeps chasing for up to 60 seconds.
- [Decoys](/items/decoy/) draw torpedoes away for 40 seconds. The Triton cannot store them.
- Finishing a mission without being spotted gives 50 extra XP.
