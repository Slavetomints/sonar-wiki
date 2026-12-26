# frozen_string_literal: true

require "json"
require "time"

# Works out the search title, description, share image, breadcrumbs, structured data and change date of every page.
class Seo < Jekyll::Generator
  priority :low

  GAME = "S.O.N.A.R."
  PARENT = {
    "items" => ["Items", "/items/"], "clothing" => ["Clothing", "/clothing/"], "upgrades" => ["Upgrades", "/upgrades/"],
    "stations" => ["Stations and faults", "/stations/"], "ports" => ["Ports", "/ports/"], "modes" => ["Game modes", "/modes/"],
    "missions" => ["Missions", "/missions/"], "submarines" => ["Submarines", "/submarines/"],
    "weapons" => ["Weapons", "/weapons/"], "units" => ["Units", "/units/"], "guides" => ["Guides", "/guides/"],
    "achievements" => ["Achievements", "/achievements/"]
  }.freeze
  SECTION = { "food" => ["Food and supplies", "/food/"], "supply" => ["Food and supplies", "/food/"], "treasure" => ["Treasure", "/treasure/"] }.freeze

  def generate(site)
    @site = site
    @first = {}
    @dates = git_dates
    site.documents.each { |d| finish(d, *describe(d)) }
    site.pages.each { |p| finish(p, p.data["seo_title"], p.data["description"], p.data["image"]) if p.html? || p.ext == ".md" }
  end

  private

  def row(name, key, value)
    @site.data[name]["data"].find { |r| r[key] == value } || {}
  end

  def coins(number)
    "#{number.to_s.gsub(/(\d)(?=(\d{3})+$)/, '\1,')} coins"
  end

  def describe(doc)
    id = doc.data["data_id"]
    title = doc.data["title"]
    case doc.collection.label
    when "items" then item(title, row("items", "id", id), plain(doc.content))
    when "clothing"
      c = row("clothing", "id", id)
      how = { "dlc" => "Comes with the Super Fan Supporter Pack DLC", "playtest" => "Given to demo and playtest players", "none" => "In the game files but not available yet" }
      ["#{title}: how to unlock", "#{title}, #{c['kind'] == 'hat' ? 'a hat' : 'an outfit'} in #{GAME} #{how[c['how']] || "Unlocks at level #{c['level']}"}. See the picture and everything else unlocked at the same level.", "/assets/img/clothing/#{id}.webp"]
    when "upgrades"
      u = row("upgrades", "id", id)
      subs = [("S-6 Blackfin" if u["sub0"]), ("S-2 Triton" if u["sub1"])].compact.join(" and ")
      ["#{title} upgrade: price and effect", "#{title} costs #{coins(u['price'])} in #{GAME} Open World, for the #{subs}. #{u['description']}", "/assets/img/upgrades/#{id}.webp"]
    when "stations"
      s = id ? row("stations", "id", id) : {}
      text = id ? "#{s['job']} #{s['where'].chomp('.')}. #{Array(s['how']).first}" : plain(doc.content)
      ["#{title}: how it works", doc.data["description"] || "#{title} in #{GAME} #{text}", s["img"] ? "/assets/img/press/#{s['img']}" : doc.data["img"] && "/assets/img/#{doc.data['img']}.webp"]
    when "achievements"
      how = row("achievements", "id", id)["how"]
      ["#{title} achievement: how to get it", "#{title} in #{GAME}: #{how} #{plain(doc.content.gsub(/^- /, ''))}", "/assets/img/achievements/#{id}.webp"]
    when "ports"
      p = row("ports", "slug", id)
      near = p["routes"].first
      ["#{title}: map location and sailing times", "#{title} is in sector #{p['sector']} of the #{GAME} open world. The closest port is #{near['name']}, #{near['min'].round} minutes away. Map and sailing times to every port.", "/assets/maps/open-world.webp"]
    when "missions"
      m = row("missions", "id", id)
      ["#{title}: mission walkthrough and map", "#{title} walkthrough for #{GAME}: #{m['type_name'].downcase} mission, #{m['difficulty_name'].downcase} difficulty. Objectives: #{m['objectives'].join(', ')}. Map with enemies, mines and patrol routes.", "/assets/maps/#{id}.webp"]
    when "weapons"
      w = row("weapons", "id", id)
      range = w["max_range"] ? ", range #{w['max_range']}" : ""
      ["#{title}: damage, #{w['max_range'] ? 'range' : 'blast radius'} and price", "#{title} in #{GAME}: damage #{w['damage']}#{range}, blast radius #{w['blast_radius']}, #{coins(w['price'])}. Hits needed to destroy every ship.", "/assets/img/weapons/#{id}.webp"]
    when "units"
      u = row("units", "id", id)
      facts = [("health #{u['base_health']}" if u["base_health"]), ("top speed #{u['max_forward_speed']}" if u["max_forward_speed"]), ("detection radius #{u['detection_radius'].round}" if u["detection_radius"]), ("reward #{coins(u['base_reward'])}" if u["base_reward"])].compact.join(", ")
      ["#{title}: stats and weaknesses".sub(" and weaknesses", id == "Player_Submarine" ? "" : " and hits to destroy"), "#{title} in #{GAME}: #{facts}.#{' Which torpedoes and mines destroy it, and how many hits it takes.' unless id == 'Player_Submarine'}", "/assets/img/#{id == "Player_Submarine" ? "units" : "ships"}/#{id}.webp"]
    when "submarines"
      s = row("submarines", "id", id || doc.basename_without_ext)
      ["#{title}: deck plan, stats and storage", "#{title} in #{GAME}, for #{s['crew']} players. #{s['description']} Interactive deck plan with every station.", "/assets/img/plans/#{s['id']}-side.webp"]
    else [doc.data["seo_title"] || title, doc.data["description"], doc.data["photo"] && "/assets/img/#{doc.data['photo']}.webp"]
    end
  end

  def item(title, i, body)
    image = "/assets/img/#{i['img']}.webp"
    facts = i["facts"].first(4).map { |k, v| "#{k.downcase} #{v}" }.join(", ")
    price = i["price"] ? " #{i['price_tag']}: #{coins(i['price'])}." : ""
    case i["kind"]
    when "treasure"
      where = [("#{i['count']} locations in the open world" if i["count"].positive?), ("found in #{i['missions'].map { |m| m['name'] }.join(', ')}" unless i["missions"].empty?)].compact.join(", ")
      ["#{title}: #{i['count'].positive? ? 'locations and value' : 'where to find it'}", "#{title} in #{GAME}: #{where}.#{price} #{i['text']}", image]
    when "food" then ["#{title}: food stats and price", "#{title} in #{GAME}: #{facts}.#{price}#{" Cook it for #{i['cook'][0]} seconds, before it burns at #{i['cook'][1]}." if i['cook']}", image]
    else ["#{title}: what it does", "#{title} in #{GAME} #{i['text'] || body}#{price} #{i['facts'].map { |k, v| "#{k}: #{v}." }.join(' ')}".squeeze(" "), image]
    end
  end

  def plain(text)
    text.gsub(/\{%.*?%\}|\{\{.*?\}\}|<[^>]+>|^\|.*$|^\{:.*$/m, " ").gsub(/\[([^\]]*)\]\([^)]*\)/, '\1').gsub(/\s+/, " ").strip
  end

  def shorten(text, limit = 158)
    text = plain(text.to_s)
    return text if text.length <= limit

    "#{text[0, limit - 3].sub(/\s+\S*\z/, '').sub(/[\s,.:;]+\z/, '')}..."
  end

  def finish(page, title, description, image)
    base = @site.config["url"]
    name = page.data["title"]
    home = page.url == "/"
    page.data["seo_title"] = home ? title : "#{title || name} | S.O.N.A.R. Wiki"
    page.data["seo_title"] = "#{name} | S.O.N.A.R. Wiki" if page.data["seo_title"].length > 70
    page.data["seo_description"] = shorten(description || @site.config["description"])
    file = image && File.exist?(File.join(@site.source, image)) ? image : nil
    page.data["seo_image"] = file || "/assets/img/share.jpg"
    page.data["seo_image_own"] = !file.nil?
    crumbs = crumbs_for(page, name)
    page.data["crumbs"] = crumbs
    path = page.respond_to?(:relative_path) ? page.relative_path : page.path
    page.data["changed"] = @dates[path]
    page.data["first_commit"] = @first[path]
    page.data["json_ld"] = JSON.generate("@context" => "https://schema.org", "@graph" => graph(page, base, name, crumbs, home)).gsub("</", '<\/')
  end

  def crumbs_for(page, name)
    return [] if page.url == "/"

    label = page.respond_to?(:collection) ? page.collection.label : nil
    trail = [PARENT[label]].compact
    trail << ["Categories", "/categories/"] if page.data["layout"] == "category"
    trail << SECTION[page.data["kind"]] if label == "items" && SECTION[page.data["kind"]]
    trail << [name, page.url]
  end

  def graph(page, base, name, crumbs, home)
    game = {
      "@type" => "VideoGame", "@id" => "#{base}/#game", "name" => "S.O.N.A.R. - Submarine Operators Not Actually Ready",
      "alternateName" => ["S.O.N.A.R.", "SONAR", "Submarine Operators Not Actually Ready"], "url" => @site.config["studio_url"],
      "sameAs" => [@site.config["steam_url"], @site.config["discord_url"]], "gamePlatform" => "PC", "applicationCategory" => "Game", "operatingSystem" => "Windows",
      "genre" => ["Co-op", "Submarine simulator"], "playMode" => %w[SinglePlayer CoOp MultiPlayer], "datePublished" => "2026-10-29",
      "author" => { "@type" => "Organization", "name" => "Abylight Barcelona" }, "publisher" => { "@type" => "Organization", "name" => "Abylight Studios" }
    }
    website = {
      "@type" => "WebSite", "@id" => "#{base}/#website", "url" => "#{base}/", "name" => @site.config["title"],
      "alternateName" => ["SONAR Wiki", "Submarine Operators Not Actually Ready Wiki", "notactuallyready.wiki"], "inLanguage" => "en", "about" => { "@id" => "#{base}/#game" }
    }
    web = {
      "@type" => crumbs.length == 1 && !%w[/about/ /privacy/].include?(page.url) ? "CollectionPage" : "WebPage", "@id" => "#{base}#{page.url}#page", "url" => "#{base}#{page.url}",
      "name" => home ? @site.config["title"] : name, "description" => page.data["seo_description"], "inLanguage" => "en",
      "isPartOf" => { "@id" => "#{base}/#website" }, "about" => { "@id" => "#{base}/#game" }, "primaryImageOfPage" => { "@type" => "ImageObject", "url" => "#{base}#{page.data['seo_image']}" }
    }
    web["@type"] = "WebPage" if home
    web["dateModified"] = page.data["changed"] if page.data["changed"]
    nodes = [website, game, web]
    unless home
      web["breadcrumb"] = { "@id" => "#{base}#{page.url}#crumbs" }
      list = [["Home", "/"], *crumbs].each_with_index.map { |(text, url), n| { "@type" => "ListItem", "position" => n + 1, "name" => text, "item" => "#{base}#{url}" } }
      nodes << article(page, base, name) if page.respond_to?(:collection) && page.collection.label == "guides"
      nodes << guide_list(base) if page.url == "/guides/"
      nodes << { "@type" => "BreadcrumbList", "@id" => "#{base}#{page.url}#crumbs", "itemListElement" => list }
    end
    nodes
  end

  def article(page, base, name)
    url = "#{base}#{page.url}"
    who = { "@type" => "Organization", "name" => @site.config["title"], "url" => "#{base}/" }
    a = { "@type" => "Article", "@id" => "#{url}#article", "headline" => name, "description" => page.data["seo_description"], "image" => "#{base}#{page.data['seo_image']}",
          "inLanguage" => "en", "articleSection" => page.data["group"], "author" => who, "publisher" => who, "mainEntityOfPage" => { "@id" => "#{url}#page" }, "about" => { "@id" => "#{base}/#game" } }
    a["datePublished"] = page.data["first_commit"] if page.data["first_commit"]
    a["dateModified"] = page.data["changed"] if page.data["changed"]
    a
  end

  def guide_list(base)
    docs = @site.collections["guides"].docs.sort_by { |d| d.data["order"] }
    { "@type" => "ItemList", "@id" => "#{base}/guides/#list", "numberOfItems" => docs.size,
      "itemListElement" => docs.each_with_index.map { |d, n| { "@type" => "ListItem", "position" => n + 1, "name" => d.data["title"], "url" => "#{base}#{d.url}" } } }
  end

  # Last commit that touched each file. Empty outside a git checkout.
  def git_dates
    dates = {}
    now = nil
    IO.popen(["git", "-C", @site.source, "-c", "core.quotePath=false", "log", "--format=@%cI", "--name-only"], err: File::NULL, &:read).each_line(chomp: true) do |line|
      if line.start_with?("@") then now = line[1..]
      elsif !line.empty?
        dates[line] ||= now
        @first[line] = now
      end
    end
    dates
  rescue Errno::ENOENT
    {}
  end
end
