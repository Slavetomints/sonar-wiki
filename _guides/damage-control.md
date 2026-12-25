---
title: Damage control
order: 4
description: "Which tool fixes which fault in S.O.N.A.R., how long repairs take, what to fix first and how a submarine is lost."
see: ["/stations/diagnostics/", "/values/#faults", "/stations/heat-and-noise/"]
---
[Diagnostics](/stations/diagnostics/) names the room and type of every fault.

## What fixes what

| Fault | Tool | Full repair |
|---|---|---|
| [Fire](/stations/fire/) | [Fire extinguisher](/items/fire-extinguisher/) | 2.5 s |
| [Hull breach](/stations/hull-breach/) | [Blowtorch](/items/blowtorch/) | 2.5 s |
| [Pipe leak](/stations/pipe-leak/) | [Wrench](/items/wrench/) | 5 s |
| [Blown fuse](/stations/fuses/) | [Fuse](/items/fuse/) | Replace it |
| [Flooding](/stations/flooding/) | The room's water pump | 10% per second |
{:.data}

## Order

1. Fires. After 10 seconds each one has a 10% chance to spread every second.
2. Leaks. Each adds 1% water per second, and pumping only helps for good once the leak is sealed.
3. Fuses. Two or more blown fuses start fires, and five or more start them over five times as often.
4. Pump out the water. A flooded room makes the submarine sink.

## Losing the submarine

- More than 20 faults at once, or 15 in Deathmatch.
- Going below the hull limit: 1,400 m, or 400 m in Open World before [High-Pressure Welds](/upgrades/high-pressure-welds-i/).
- 60 seconds without air.
- Every engine dry and no fuel cans left.

## Fewer faults

- Keep the fans on when no enemy is near. Heat causes fires and blown fuses.
- Stay above half of the maximum depth, 700 m in Missions. Leaks get more common below it, and five times as common below three quarters.
- With one player on the submarine, only heat causes random faults.
