---
title: "Running the engine room"
seo_title: "Engine guide: fuel, speed and overheating"
group: Stations
order: 13
description: "How the engines work in S.O.N.A.R.: speed and fuel use at each power level, how far a tank lasts, and how to use overload without a lockout."
card: "Speed, fuel and how to use overload without a lockout."
photo: items/tile-items
alt: "Tools and supplies from the submarine"
see: ["/stations/engines/", "/items/fuel-can/", "/upgrades/engine-overdrive-i/"]
sources:
  "Lead": [data, code, sums]
  "Overload": [data, code]
  "Fuel": [data, code]
---
| Power | Top speed | Fuel use | Distance per tank | Engine noise |
|---|---|---|---|---|
| Silent running | 3.25 | Half | 5,850 | 10% |
| Cruise | 5 | Normal | 4,500 | 20% |
| Overload | 10 | 1.5 times | 6,000 | 30% |
{:.data}

## Overload

An engine overheats after 25 seconds on overload, then locks out for 25. A full cool-down takes 45 seconds.

1. Go to overload.
2. Drop back after 20 seconds.
3. Give it 45 seconds before the next burst.

[Engine Overdrive II](/upgrades/engine-overdrive-ii/) raises the limit from 25 to 40 seconds in Open World. The Blackfin starts Open World with no power levers. [Engine Overdrive I](/upgrades/engine-overdrive-i/) adds the one for engine 1 and Overdrive II the one for engine 2. The Triton has its lever from the start.

After overheating, or running dry, an engine stays off until somebody switches it back on.

Overload also counts as a hot submarine, so expect a fire and a blown fuse every three minutes or so while it is on.

## Fuel

- One [can](/items/fuel-can/) fills half a tank and costs 500 in port.
- A full tank lasts 15 minutes at cruise, so an engine burns a can every 7.5 minutes.
- The Blackfin has two engines and the Triton has one.
- Refill at half a tank or less.
- An engine burns fuel for as long as it is switched on, even when you are not moving.
- With every engine off there is no power, and you cannot steer, dive or run the snorkel.

<figure class="shot"><img src="{{ '/assets/img/manual/8.webp' | relative_url }}" alt="Air and fuel pages of the crew manual" width="1600" height="800" loading="lazy"></figure>

An engine that runs dry costs speed, power and electronics. If every engine is dry and there are no cans on board, the submarine is lost.

## When to use what

- **Silent running** near enemies
- **Cruise** when nothing is close
- **Overload** to leave a chase or beat a time limit
