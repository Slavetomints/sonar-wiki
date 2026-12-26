# S.O.N.A.R. Wiki

Unofficial stats and reference for S.O.N.A.R. - Submarine Operators Not Actually Ready, at [notactuallyready.wiki](https://notactuallyready.wiki).

This is a fan project. It is not affiliated with, endorsed by or run by Abylight Barcelona or Abylight Studios. The game, its name and its artwork belong to them. [Official S.O.N.A.R. page](https://abylightstudios.com/game/sonar/).

## Run it locally

Needs Ruby 3.4 and Bundler.

```
bundle install
bundle exec jekyll serve --livereload
```

Then open http://localhost:4000. Pushing to `main` deploys the site to GitHub Pages.

## Where things are

- `_data`: stats taken from the game files. Most of it is generated, so report mistakes instead of editing the numbers by hand.
- `_items`, `_clothing`, `_upgrades`, `_stations`, `_ports`, `_modes`, `_missions`, `_units`, `_weapons`, `_submarines`, `_achievements`: one page each. Mission walkthroughs live here.
- `_plugins/seo.rb`: search titles, descriptions, breadcrumbs and structured data.
- The `.txt` file with a random name: public IndexNow key, used by the deploy workflow to tell search engines about changes.
- `assets/maps`: map images and marker positions.

Every page has a link to report a mistake and one to edit it. Editing on GitHub makes a fork and offers to open a pull request.
