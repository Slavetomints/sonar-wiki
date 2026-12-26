---
title: Heat and noise
order: 25
group: fault
icon: fan
img: manual/6
alt: Manual page about silent running and fans
see: ["/stations/diagnostics/", "/upgrades/soundproofing-i/", "/upgrades/enhanced-ventilation-i/"]
---
Turning the fans off lowers the noise and raises the temperature. Heat causes fires and blown fuses. Each deck heats up on its own, and the hotter one counts. The temperature is shown on a page of the [Diagnostics](/stations/diagnostics/) station.

## Noise

| Source | Noise |
|---|---|
| Engines on silent running, cruise, overload | 10%, 20%, 30% |
| Moving, at full throttle on any engine setting | 20% |
| All fans on | 20% |
| Active sonar | 20% |
| Recovery tube | 20% |
| On the surface | 10% |
| Alarm, a button at Diagnostics | 10% |
{:.data .nums}

Engines make noise whenever they are on, even when the submarine is not moving.

## Detection

An enemy spots the submarine when the distance between them is less than the enemy's detection radius plus the submarine's noise radius. Distance includes depth. It takes four seconds in range to be spotted, and 12 seconds out of range to be forgotten.

At 100% noise the noise radius is 169. In Open World, [Soundproofing I](/upgrades/soundproofing-i/) lowers that to 143 and [Soundproofing II](/upgrades/soundproofing-ii/) to 118.

The [open world map](/map/) and the mission maps draw detection circles when warships or krakens are shown. The depth and noise sliders resize them.
