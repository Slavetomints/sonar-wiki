---
title: "Reading the sonar"
seo_title: "How to read sonar: every signature"
group: Stations
order: 10
description: "How to read the sonar in S.O.N.A.R.: the sound signature of every ship, whale and kraken, how far it reaches and how much noise it makes."
card: "Every sound signature and how to tell them apart."
photo: press/manual
alt: "The crew manual open on a table"
see: ["/stations/sonar/", "/units/", "/upgrades/long-range-sonar-i/"]
sources:
  "Lead": [text, code]
  "Signatures": [text, data]
  "Tagging a contact": [code]
  "Range": [data, code]
  "Noise": [data, code]
  "Fog of war": [code]
---
Lines in the middle of the display are warships. Lines at the outer ends are civilians.

## Signatures

<div class="scroll"><table class="data"><thead><tr><th>Contact</th><th>Sound</th><th>What to look for</th></tr></thead><tbody><tr><td><a href="{{ '/units/enemy-submarine/' | relative_url }}">Enemy Submarine</a></td><td class="sig"><img src="{{ '/assets/img/signals/submarine.webp' | relative_url }}" alt="Enemy Submarine sound signature" width="215" height="74" loading="lazy"></td><td>One line in the middle</td></tr><tr><td><a href="{{ '/units/enemy-frigate/' | relative_url }}">Enemy Frigate</a></td><td class="sig"><img src="{{ '/assets/img/signals/frigate.webp' | relative_url }}" alt="Enemy Frigate sound signature" width="215" height="74" loading="lazy"></td><td>Two lines in the middle</td></tr><tr><td><a href="{{ '/units/enemy-destroyer/' | relative_url }}">Enemy Destroyer</a></td><td class="sig"><img src="{{ '/assets/img/signals/destroyer.webp' | relative_url }}" alt="Enemy Destroyer sound signature" width="215" height="74" loading="lazy"></td><td>Three lines in the middle</td></tr><tr><td><a href="{{ '/units/enemy-aircraft-carrier/' | relative_url }}">Enemy Aircraft Carrier</a></td><td class="sig"><img src="{{ '/assets/img/signals/aircraft-carrier.webp' | relative_url }}" alt="Enemy Aircraft Carrier sound signature" width="215" height="74" loading="lazy"></td><td>Five lines packed together in the middle</td></tr><tr><td><a href="{{ '/units/hostile-kraken/' | relative_url }}">Hostile Kraken</a></td><td class="sig"><img src="{{ '/assets/img/signals/kraken.webp' | relative_url }}" alt="Hostile Kraken sound signature" width="215" height="78" loading="lazy"></td><td>Scattered dashes</td></tr><tr><td><a href="{{ '/units/whale/' | relative_url }}">Whale</a></td><td class="sig"><img src="{{ '/assets/img/signals/whale.webp' | relative_url }}" alt="Whale sound signature" width="215" height="78" loading="lazy"></td><td>Broken dashes at both ends</td></tr><tr><td><a href="{{ '/units/civil-fishing-boat/' | relative_url }}">Civil Fishing Boat</a></td><td class="sig"><img src="{{ '/assets/img/signals/fishing-boat.webp' | relative_url }}" alt="Civil Fishing Boat sound signature" width="215" height="74" loading="lazy"></td><td>One line at each end</td></tr><tr><td><a href="{{ '/units/civil-tugboat/' | relative_url }}">Civil Tugboat</a></td><td class="sig"><img src="{{ '/assets/img/signals/tugboat.webp' | relative_url }}" alt="Civil Tugboat sound signature" width="215" height="74" loading="lazy"></td><td>Two lines close together at the right end</td></tr><tr><td><a href="{{ '/units/civil-oil-tanker/' | relative_url }}">Civil Oil Tanker</a></td><td class="sig"><img src="{{ '/assets/img/signals/oil-tanker.webp' | relative_url }}" alt="Civil Oil Tanker sound signature" width="215" height="74" loading="lazy"></td><td>Two lines at each end</td></tr><tr><td><a href="{{ '/units/civil-container-ship/' | relative_url }}">Civil Container Ship</a></td><td class="sig"><img src="{{ '/assets/img/signals/container-ship.webp' | relative_url }}" alt="Civil Container Ship sound signature" width="215" height="74" loading="lazy"></td><td>Three lines at each end</td></tr></tbody></table></div>

## Tagging a contact

1. Turn the sonar until it points at the contact.
2. Compare the pattern with the references.
3. Pick the match. The tag then shows at the [helm](/stations/helm/), [dive control](/stations/dive-control/), [navigation](/stations/navigation/) and [weapons](/stations/weapons/) stations.

Sinking an ally costs 20 XP, and in escort and defense missions it can cost the mission.

With the sonar off, a tagged ship disappears from the screens unless the [periscope](/guides/identifying-ships/) has it in view. The tag is not lost. Switch the sonar back on and the ship is already identified.

## Range

| Sonar | Range |
|---|---|
| Standard | 500 |
| [Long-Range Sonar I](/upgrades/long-range-sonar-i/) | 625 |
| [Long-Range Sonar II](/upgrades/long-range-sonar-ii/) | 750 |
{:.data}

The standard range is 150 more than an [MK-3](/weapons/mk-3-torpedo/) can travel.

The Triton's sonar shows no echoes for treasure or ports.

## Noise

Active sonar adds 20% noise, which lets enemies spot you from about 34 further away. The periscope adds none, but only shows what is in view.

## Fog of war

Fog clears out to the sonar range while the sonar is on, and to a quarter of that when it is off.
