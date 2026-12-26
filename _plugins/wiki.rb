# frozen_string_literal: true

require "cgi"
require "json"

# Search index and list of recent edits. Runs after seo.rb, which works out descriptions and pictures.
class Wiki < Jekyll::Generator
  priority :lowest

  SITE_PAGES = %w[/about/ /privacy/ /sitemap/ /changes/ /search/ /404.html /data/ /categories/ /versions/].freeze
  KINDS = {
    "weapons" => "Weapon", "units" => "Unit", "missions" => "Mission", "submarines" => "Submarine",
    "upgrades" => "Upgrade", "ports" => "Port", "modes" => "Game mode", "guides" => "Guide", "achievements" => "Achievement"
  }.freeze
  GROUPS = { "food" => "Food", "supply" => "Supply", "tool" => "Tool", "treasure" => "Treasure", "station" => "Station", "fault" => "Fault" }.freeze
  PICTURE_LIMIT = 200_000

  def generate(site)
    @site = site
    @docs = site.pages.select { |p| p.html? || p.ext == ".md" } + site.documents
    site.data["changes"] = changes
    site.data["search"] = index
    site.data["navboxes"] = navboxes
  end

  private

  def kind(doc)
    label = doc.respond_to?(:collection) ? doc.collection.label : nil
    case label
    when nil then SITE_PAGES.include?(doc.url) ? "Site" : doc.data["layout"] == "category" ? "Category" : "Page"
    when "clothing" then doc.data["kind"] == "hat" || doc.data["data_id"].to_s.start_with?("hat") ? "Hat" : "Outfit"
    when "items" then GROUPS.fetch(doc.data["kind"], "Item")
    when "stations" then GROUPS.fetch(doc.data["group"], "Page")
    else KINDS.fetch(label)
    end
  end

  # First line for link previews, without the words that are only there for search engines
  def summary(doc)
    if doc.data["layout"] == "mission"
      return @site.data["missions"]["data"].find { |m| m["id"] == doc.data["data_id"] }["description"]
    end

    text = doc.data["seo_description"].to_s.sub(/\A#{Regexp.escape(doc.data['title'].to_s)}(?:, ([^.]*?))? in (?:the )?S\.O\.N\.A\.R\.:?\s*/) { $1 ? "#{$1}. " : "" }
    text = text.sub(/ (?:See the picture and|Which torpedoes and mines|Map and sailing times|Hits needed to destroy).*\z/, "")
    text = text.gsub("S.O.N.A.R. Open World", "Open World").gsub("the S.O.N.A.R. open world", "the open world").strip
    text = "#{text[0].upcase}#{text[1..]}" unless text.empty?
    text
  end

  def index
    names = @site.data["search_names"] || {}
    lost = (names["pages"] || {}).keys - @docs.map(&:url)
    raise "search_names.yml has pages that do not exist: #{lost.join(', ')}" if lost.any?

    base = @site.config["baseurl"].to_s
    list = @docs.reject { |d| d.data["sitemap"] == false || d.url == "/" }.map do |d|
      image = d.data["seo_image"] if d.data["seo_image_own"]
      image = nil if image && File.size(File.join(@site.source, image)) > PICTURE_LIMIT
      { "t" => d.data["title"], "k" => kind(d), "u" => base + d.url, "a" => names.dig("pages", d.url), "d" => summary(d), "i" => image && base + image }.compact
    end
    list + (names["sections"] || []).map { |s| { "t" => s["name"], "k" => "Section", "u" => base + s["url"] } }
  end

  ROWS = {
    "items" => ["kind", { "food" => "Food", "supply" => "Supplies", "tool" => "Tools", "treasure" => "Treasure", "toy" => "Recreation" }],
    "clothing" => ["kind", { "outfit" => "Outfits", "hat" => "Hats" }],
    "achievements" => ["group", {
      "first" => "First hour", "friends" => "With friends", "sonar" => "Sonar and periscope", "station" => "Stations",
      "food" => "Food and rest", "combat" => "Combat", "explore" => "Exploring", "long" => "Long ones"
    }],
    "stations" => ["group", { "station" => "Stations", "fault" => "Faults", "crew" => "Crew" }]
  }.freeze
  NAMES = Seo::PARENT

  # The folded box at the bottom of a page that lists its whole group, as rows of [label, pages]
  def navboxes
    @site.collections.reject { |name, c| name == "posts" || c.docs.empty? }.to_h do |name, collection|
      docs = collection.docs.sort_by { |d| [d.data["order"] || 999, d.data["title"].to_s] }
      rows =
        if ROWS[name]
          key, labels = ROWS[name]
          docs.group_by { |d| labels.fetch(d.data[key]) }.sort_by { |label, _| labels.values.index(label) }
        elsif name == "missions"
          type = @site.data["missions"]["data"].to_h { |m| [m["id"], m["type_name"]] }
          docs.group_by { |d| type[d.data["data_id"]] }.sort
        elsif name == "weapons" then docs.group_by { |d| d.data["data_id"].start_with?("Mine") ? "Mines" : "Torpedoes" }.to_a
        elsif name == "units" then docs.group_by { |d| d.data["data_id"].start_with?("Enemy", "Underwater") ? "Hostile" : d.data["data_id"].start_with?("Civil") ? "Civilian" : "Other" }.to_a
        else [[nil, docs]]
        end
      [name, { "name" => NAMES[name][0], "url" => NAMES[name][1], "rows" => rows }]
    end
  end

  # Commits, newest first, with the wiki pages each one touched
  def changes
    pages = @docs.to_h { |d| [d.respond_to?(:relative_path) ? d.relative_path : d.path, d] }
    list = []
    IO.popen(["git", "-C", @site.source, "-c", "core.quotePath=false", "log", "-n", "60", "--format=@%H %cI %s", "--name-only"], err: File::NULL, &:read).each_line(chomp: true) do |line|
      if line.start_with?("@")
        id, date, text = line[1..].split(" ", 3)
        text = text.to_s.sub(/\A\w+(\([^)]*\))?!?: /, "")
        list << { "id" => id, "date" => date, "text" => "#{text[0]&.upcase}#{text[1..]}", "pages" => [] }
      elsif (doc = pages[line])
        list.last["pages"] << { "title" => doc.data["title"], "url" => doc.url }
      end
    end
    list
  rescue Errno::ENOENT
    []
  end
end

# After every page is rendered: heading links, contents boxes and "What links here".
module WikiPages
  MARK = %r{<!--body-->(.*)<!--/body-->}m
  TOC_FROM = 4
  NOT_SOURCES = %w[/ /sitemap/ /changes/ /search/ /404.html /compare/ /categories/ /versions/ /data/].freeze

  module_function

  def run(site)
    base = site.config["baseurl"].to_s
    docs = (site.pages + site.documents).select { |d| d.output&.match?(MARK) }
    by_url = docs.to_h { |d| [d.url, d] }
    links = Hash.new { |h, k| h[k] = [] }
    docs.each do |d|
      next if NOT_SOURCES.include?(d.url) || %w[category].include?(d.data["layout"])

      targets(d.output[MARK, 1], base).each { |u| links[u] << d if by_url[u] && u != d.url }
    end
    boxes = site.data["navboxes"].transform_values { |b| navbox(b, base) }
    docs.each do |d|
      box = boxes[d.collection.label].to_s.sub(%(<a href="#{base}#{d.url}">)) { |a| a.sub(">", ' aria-current="page">') } if d.respond_to?(:collection)
      d.output = d.output.sub("<!--navbox-->") { box.to_s }
      d.output = d.output.sub(MARK) { headings($1, d.url) }
      d.output = d.output.sub("<!--links-->") { backlinks(links[d.url], base) }
    end
  end

  # Lists that show a page among its siblings are left out, or every ruby would link to every emerald
  def targets(html, base)
    html.gsub(%r{<ul class="tiles">.*?</ul>}m) { |list| list.include?('aria-current="page"') ? "" : list }
        .scan(/href="#{Regexp.escape(base)}(\/[^"#?]*)/).flatten.uniq
  end

  def backlinks(from, base)
    return "" if from.empty?

    rows = from.sort_by { |d| d.data["title"].to_s.downcase }.map { |d| %(<li><a href="#{base}#{d.url}">#{CGI.escapeHTML(d.data['title'].to_s)}</a></li>) }
    %(<details class="fold"><summary>What links here (#{from.size})</summary><ul class="sitelist">#{rows.join}</ul></details>)
  end

  def navbox(box, base)
    rows = box["rows"].map do |label, docs|
      %(<div>#{"<dt>#{label}</dt>" if label}<dd>#{docs.map { |d| %(<a href="#{base}#{d.url}">#{CGI.escapeHTML(d.data['title'].to_s)}</a>) }.join(' ')}</dd></div>)
    end
    %(<details class="fold navbox"><summary>#{box['name']}</summary><dl>#{rows.join}</dl></details>)
  end

  def headings(html, url)
    return html if url == "/"

    seen = html.scan(/\bid="([^"]+)"/).flatten
    depth = 0
    toc = []
    out = html.gsub(%r{<(/?)(details|a|aside|button)\b[^>]*>|<h2([^>]*)>(.*?)</h2>}m) do |tag|
      if $2
        depth += $1.empty? ? 1 : -1
        next tag
      end
      next tag if depth.positive?

      attrs, inner = $3, $4
      text = inner.gsub(%r{<sup class="src">.*?</sup>}, "").gsub(/<[^>]+>/, "").strip
      id = attrs[/\bid="([^"]+)"/, 1]
      unless id
        slug = Jekyll::Utils.slugify(CGI.unescapeHTML(text))
        id = slug
        n = 1
        id = "#{slug}-#{n += 1}" while seen.include?(id)
        seen << id
        attrs = %(#{attrs} id="#{id}")
      end
      toc << [id, text] unless text == "See also"
      %(<h2#{attrs}>#{inner}<a class="anchor" href="##{id}" aria-label="Link to #{text}">#</a></h2>)
    end
    box = toc.size < (out.include?("<!--toc-->") ? 2 : TOC_FROM) ? "" : %(<details class="toc" open><summary>Contents</summary><ul>#{toc.map { |id, text| %(<li><a href="##{id}">#{text}</a></li>) }.join}</ul></details>)
    return out.sub("<!--toc-->", box) if out.include?("<!--toc-->")

    box.empty? ? out : out.sub(/<h2/) { "#{box}<h2" }
  end
end

Jekyll::Hooks.register(:site, :post_render) { |site| WikiPages.run(site) }

# Pictures in the search index get the same address as on the pages, so they are only downloaded once
Jekyll::Hooks.register :pages, :post_render do |page|
  next unless page.url == "/search.json"

  base = page.site.config["baseurl"].to_s
  page.output = page.output.gsub(%r{"i":"#{Regexp.escape(base)}(/assets/[^"?]+)"}) { %("i":"#{base}#{$1}?v=#{page.site.config['asset_hashes'][$1]}") }
end
