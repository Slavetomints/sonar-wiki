# frozen_string_literal: true

require "csv"
require "json"

# Builds the category pages and the downloads from _data. Runs before seo.rb, so these pages get titles and descriptions too.
class Categories < Jekyll::Generator
  priority :high

  # Files that would make a poor spreadsheet are JSON only
  JSON_ONLY = %w[plans walkthroughs scoring values levels].freeze
  LABELS = {
    "achievements" => "Achievements", "clothing" => "Clothing", "deathmatch" => "Deathmatch maps", "food" => "Food", "items" => "Items",
    "landmarks" => "Landmarks", "levels" => "Levels", "missions" => "Missions", "plans" => "Submarine floor plans", "ports" => "Ports", "roles" => "Crew titles",
    "scoring" => "XP and grade rules", "sectors" => "Open world sectors", "stations" => "Stations", "submarines" => "Submarines", "treasures" => "Treasure",
    "units" => "Units", "upgrades" => "Upgrades", "values" => "Game values", "walkthroughs" => "Mission routes", "weapons" => "Weapons"
  }.freeze

  def generate(site)
    @site = site
    @docs = %w[items clothing missions upgrades units weapons].to_h { |c| [c, site.collections[c].docs.to_h { |d| [d.data["data_id"], d] }] }
    @list = []
    build
    site.data["categories"] = @list
    downloads
  end

  private

  def rows(name, &)
    @site.data[name]["data"].select(&).filter_map { |r| @docs[name][r["id"]] }
  end

  def add(group, title, docs)
    return if docs.empty?

    slug = Jekyll::Utils.slugify(title)
    names = docs.map { |d| d.data["title"] }
    text = +"#{title} in S.O.N.A.R.: "
    shown = names.take_while.with_index { |n, i| i.zero? || (text + names[0..i].join(", ")).length < 125 }
    text << shown.join(", ") << (shown.size < names.size ? " and #{names.size - shown.size} more." : ".")
    text << " A list of #{docs.size} pages." if text.length < 50
    page = Jekyll::PageWithoutAFile.new(@site, @site.source, "categories/#{slug}", "index.html")
    page.data.merge!("title" => title, "layout" => "category", "description" => text, "members" => docs, "generated" => true)
    @site.pages << page
    entry = { "title" => title, "url" => "/categories/#{slug}/", "group" => group, "size" => docs.size }
    @list << entry
    docs.each { |d| (d.data["cats"] ||= []) << entry }
  end

  def build
    add "Shops and money", "Sold in ports", rows("items") { |i| i["price_tag"] == "Shop price" } + rows("weapons") { true }
    add "Shops and money", "Open world treasure", rows("items") { |i| i["count"].to_i.positive? }
    add "Shops and money", "Mission-only treasure", rows("items") { |i| i["kind"] == "treasure" && i["count"].to_i.zero? }
    add "Shops and money", "Food for the grill", rows("items") { |i| i["cook"] }
    add "Submarines", "Blackfin upgrades", rows("upgrades") { |u| u["sub0"] }
    add "Submarines", "Triton upgrades", rows("upgrades") { |u| u["sub1"] }
    add "Combat", "Torpedoes", rows("weapons") { |w| w["max_range"] }
    add "Combat", "Mines", rows("weapons") { |w| !w["max_range"] }
    add "Combat", "Targets with a bounty", rows("units") { |u| u["base_reward"] }
    missions
    add "Clothing", "Supporter Pack clothing", rows("clothing") { |c| c["how"] == "dlc" }
    add "Clothing", "Playtest clothing", rows("clothing") { |c| c["how"] == "playtest" }
    food = @site.data["food"]["data"].group_by { |f| f["unlock_level"] }
    (1..20).each do |n|
      ids = (food[n] || []).map { |f| f["id"] }
      add "Unlocks by level", "Unlocks at level #{n}", rows("items") { |i| ids.include?(i["id"]) } + rows("clothing") { |c| c["how"] == "level" && c["level"] == n }
    end
  end

  def missions
    all = @site.data["missions"]["data"]
    all.map { |m| m["type_name"] }.uniq.sort.each { |t| add "Missions by type", "#{t} missions", rows("missions") { |m| m["type_name"] == t } }
    all.sort_by { |m| m["difficulty"] }.map { |m| m["difficulty_name"] }.uniq.each { |t| add "Missions by difficulty", "#{t} missions", rows("missions") { |m| m["difficulty_name"] == t } }
    add "Missions by conditions", "Missions with a time limit", rows("missions") { |m| m["time_limit_min"] }
    add "Missions by conditions", "Missions with fog of war", rows("missions") { |m| m["fog_of_war"] }
    add "Missions by conditions", "Night missions", rows("missions") { |m| m["weather"].start_with?("Night") }
    add "Missions by conditions", "Missions in a storm", rows("missions") { |m| m["weather"].include?("storm") }
    @docs["units"].each_value do |d|
      slug = d.basename_without_ext
      add "Missions by target", "Missions with #{d.data['title']}", rows("missions") { |m| m["units"].any? { |u| u["unit"] == slug } }
    end
  end

  def downloads
    @site.data["downloads"] = LABELS.map do |name, label|
      data = @site.data[name]
      files = [file("#{name}.json", JSON.pretty_generate(data))]
      files << file("#{name}.csv", csv(data["data"])) unless JSON_ONLY.include?(name)
      { "name" => label, "rows" => data["data"].size, "files" => files }
    end
  end

  def file(name, text)
    page = Jekyll::PageWithoutAFile.new(@site, @site.source, "data", name)
    page.content = text
    page.data.merge!("layout" => nil, "render_with_liquid" => false, "sitemap" => false)
    @site.pages << page
    { "url" => "/data/#{name}", "type" => name.split(".").last.upcase, "kb" => (text.bytesize / 1024.0).ceil }
  end

  def csv(rows)
    keys = rows.flat_map(&:keys).uniq
    CSV.generate do |out|
      out << keys
      rows.each { |r| out << keys.map { |k| r[k].is_a?(Enumerable) ? JSON.generate(r[k]) : r[k] } }
    end
  end
end
