---
title: "Aiming torpedoes"
seo_title: "How to aim torpedoes and lead a target"
group: Stations
order: 12
description: "How to hit moving ships in S.O.N.A.R.: where to aim, how fast warships turn, and how to bait one into a head-on shot."
card: "Where to aim, and how to bait a ship into a head-on shot."
photo: manual/5
alt: "Torpedo pages of the crew manual"
see: ["/weapons/", "/units/"]
sources:
  "Why the bow": [data, models, sums]
  "On the Triton": [code]
  "On the Blackfin": [code]
  "The bait shot": [code, data, models]
  "When ships notice a torpedo": [data, code, models, sums]
  "How fast ships turn": [code, data, sums]
---
Aim at the very front of the ship, the tip of the bow.

## Why the bow

Warships are long and slow. While the torpedo travels, the ship sails forward and the torpedo hits it further back.

| Target, crossing in front of you | Aim at the bow | Aim at the middle |
|---|---|---|
| [Aircraft carrier](/units/enemy-aircraft-carrier/) | Hits at any range | Hits at any range |
| [Destroyer](/units/enemy-destroyer/) | Hits at any range | Misses near the end of an MK-3's range |
| [Frigate](/units/enemy-frigate/) | Hits at any range | Misses from about 230 |
| [Submarine](/units/enemy-submarine/) | Misses from about 230 | Only hits up close |
{:.data}

In the periscope, the number under the marker of a tagged ship is its distance. For a submarine far away, aim half its length in front of the bow. If a ship is coming at you or sailing straight away, aim at the middle of it.

## On the Triton

1. Come up to periscope depth and zoom in.
2. Put the crosshair on the bow, still touching the ship so that it stays highlighted.
3. Fire.

While the target is highlighted, the torpedo follows its depth by itself. With nothing highlighted it runs at your own depth, so it can pass underneath a surface ship.

## On the Blackfin

Torpedoes hold the exact line they were fired on, up and down as well as left and right. Aim at the target's depth, or bring the submarine level with it.

The aiming line on the [weapons](/stations/weapons/) screen is as long as the selected weapon can travel.

## The bait shot

Warships react to your torpedoes. When one gets close, the ship turns and sails toward where it came from.

1. Fire one MK-3 at the ship. It does not have to hit.
2. Move off the line you fired along.
3. Wait for the ship to start turning, then about 10 seconds more for the bow to come round.
4. Fire two more straight at it. A frigate facing you can be hit from about 370, because the distance is measured to the middle of the ship.

A frigate or submarine sinks to two MK-3 hits.

Firing makes no noise and does not count as being spotted. Ships never try to dodge.

## When ships notice a torpedo

| Ship | Notices a torpedo at | Spots a silent submarine at |
|---|---|---|
| [Submarine](/units/enemy-submarine/) | 110 | 146 |
| [Frigate](/units/enemy-frigate/) | 128 | 171 |
| [Destroyer](/units/enemy-destroyer/) | 128 | 171 |
| [Aircraft carrier](/units/enemy-aircraft-carrier/) | 146 | 195 |
{:.data}

- Both are measured from the middle of the ship and include depth.
- Your noise adds to the second number, but not to the first.
- The torpedo has to cross into that distance. One fired from closer gets no reaction.
- The ship sails to the point on the torpedo's path where it came within the second number. It gives up when it gets there, or after 60 seconds.
- A ship that is already chasing you ignores your torpedoes.

From the side, the ship reacts in the last 7 to 10 seconds of the torpedo's run, carriers first and submarines last. If it is already facing you, it starts moving toward you 4 to 6 seconds before the hit.

## How fast ships turn

| Situation | Time for a half turn |
|---|---|
| Hunting you or a torpedo | 18 s |
| Sharp corner of a patrol route | 4 s |
| Gentle corner of a patrol route | Under 1 s |
{:.data}

Do not fire at a ship that is about to reach the end of its route. Wait for it to turn first.
