---
title: "Food, sleep and coffee"
seo_title: "Food guide: best value, cooking, sleep"
group: Crew
order: 41
description: "The best food for the money in S.O.N.A.R., exact grill times so nothing burns, and how sleep, coffee and medkits keep a crew on its feet."
card: "Best food for the money, grill times, sleep and coffee."
photo: press/galley
alt: "The cook at the grill with steaks and chicken"
see: ["/food/", "/stations/crew-status/", "/upgrades/cooking-grill/"]
sources:
  "Lead": [data, sums]
  "Value for money": [data, sums]
  "Cooking": [data, code]
  "Not throwing up": [code, data]
  "Sleep and coffee": [data, code]
  "For a one-hour trip": [sums]
---
A full food bar lasts 11.5 minutes and full stamina 14.5. A [banana](/items/banana/) is the cheapest way to fill up, and a [beef steak](/items/beef-steak/) fills the whole bar in one go.

## Value for money

{% assign ids = "banana,donut,sandwich,orange,cookie,sausage,croissant,chips,apple,hamburger-patty,bagel,sub-sandwich,chicken-drumstick,muffin,pear,cereal-bar,pink-donut,pretzel,fish-steak,beef-steak" | split: "," %}<div class="scroll"><table class="data sortable"><thead><tr><th>Food</th><th class="n">Food bar</th><th class="n">Price</th><th class="n">Food bar per 100 coins</th></tr></thead><tbody>{% for id in ids %}{% assign i = site.data.items.data | where: "slug", id | first %}{% assign f = site.data.food.data | where: "id", i.id | first %}<tr><td><a href="{{ '/items/' | append: id | append: '/' | relative_url }}">{{ f.name }}</a></td><td class="n" data-v="{{ f.hunger }}">{{ f.hunger | times: 100 | round }}%</td><td class="n" data-v="{{ f.price }}">{% include coin.html n=f.price %}</td>{% assign v = f.hunger | times: 10000.0 | divided_by: f.price | round: 1 %}<td class="n" data-v="{{ v }}">{{ v }}%</td></tr>{% endfor %}</tbody></table></div>

The [food page](/food/) has the unlock levels.

## Cooking

Meat needs the [grill](/upgrades/cooking-grill/). You can leave it on when it is empty.

| Food | Cooked | Burned | On fire |
|---|---|---|---|
| [Sausage](/items/sausage/), [chicken](/items/chicken-drumstick/), [fish](/items/fish-steak/) | 13 s | 26 s | 40 s |
| [Hamburger patty](/items/hamburger-patty/) | 17 s | 33 s | 50 s |
| [Beef steak](/items/beef-steak/) | 20 s | 40 s | 60 s |
{:.data}

<figure class="shot small"><img src="{{ '/assets/img/posters/cook-before-eating.webp' | relative_url }}" alt="Galley poster about cooking meat before eating" width="512" height="1024" loading="lazy"></figure>

## Not throwing up

Raw food, burned food and eating on a full stomach all cause vomiting. It costs a quarter of your stamina. After a steak you stay full for 12 minutes.

## Sleep and coffee

- A full sleep takes 30 seconds.
- A [coffee](/items/coffee/) gives back 80% stamina and you can drink it at your station. In Open World the [machine](/upgrades/coffee-maker/) costs 8,500.
- A [medkit](/items/medkit/) costs 100 and treats burns and concussions.

## For a one-hour trip

Each person needs a bit over five full food bars. That is about 4,000 coins of bananas or 10,500 of steak.
