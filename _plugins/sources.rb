# frozen_string_literal: true

require "cgi"

# Numbered source marks and the Sources list at the end of a page.
# A page says where each section comes from in its front matter: `sources: { "Lead": [code], "Heat": [code, sums] }`.
# Keys are h2 headings and Lead is everything before the first one. The kinds are in _data/sources.yml, with a default for each part of the site.
module Sources
  BODY = %r{<!--body-->(.*)<!--/body-->}m
  SKIP = ["See also", "Guides"].freeze

  module_function

  def run(site)
    @kinds = site.data["sources"]["kinds"]
    @defaults = site.data["sources"]["defaults"]
    @build = site.config["game_build"]
    (site.pages + site.documents).each do |d|
      next unless d.output&.include?("<!--sources-->")

      wanted = d.data["sources"] || @defaults[part(d)] || {}
      list = []
      d.output = d.output.sub(BODY) { "<!--body-->#{mark($1, wanted, list, d.url)}<!--/body-->" }
      list << "press" if d.output[BODY, 1].include?("/assets/img/press/") && !list.include?("press")
      d.output = d.output.sub("<!--sources-->") { block(list, site) }
    end
  end

  def part(doc)
    doc.respond_to?(:collection) ? doc.collection.label : doc.url
  end

  def mark(html, wanted, list, url)
    parts = html.split(/(?=<h2\b)/)
    parts.unshift("") if html.start_with?("<h2")
    left = wanted.keys - %w[Lead All]
    out = parts.each_with_index.map do |text, i|
      name = i.zero? ? "Lead" : CGI.unescapeHTML(text[%r{<h2[^>]*>(.*?)</h2>}m, 1].to_s.gsub(/<[^>]+>/, "")).strip.tr("“”‘’", %q(""''))
      left.delete(name)
      kinds = wanted[name] || (SKIP.include?(name) ? nil : wanted["All"])
      kinds ? place(text, kinds, list, heading: !wanted.key?(name)) : text
    end
    raise "#{url}: sources names a section that is not on the page: #{left.join(', ')}" unless left.empty?

    out.join
  end

  # The mark goes at the end of the last paragraph or list item, or in the table heading when there is only a table.
  # When every section of a page has the same sources it goes on the headings.
  def place(html, kinds, list, heading:)
    numbers = kinds.map do |k|
      raise "unknown source #{k}" unless @kinds.key?(k)

      list << k unless list.include?(k)
      list.index(k) + 1
    end
    sup = numbers.sort.map { |n| %(<sup class="src"><a href="#source-#{n}" aria-label="Source #{n}">[#{n}]</a></sup>) }.join
    text = html.split(/<aside\b/, 2).first.gsub(%r{<(noscript|nav)\b.*?</\1>}m) { |x| " " * x.length }
    at = (heading && (text.index("</h2>") || text.index("</h1>"))) || text.rindex(%r{</p>|</li>}) || text.index("</th>") || text.index("</h2>") || text.index("</h1>")
    at ? html.dup.insert(at, sup) : html
  end

  def block(list, site)
    return "" if list.empty?

    rows = list.each_with_index.map do |k, i|
      s = @kinds[k]
      text = CGI.escapeHTML(s["text"].gsub("BUILD", @build))
      link = s["link"] && site.config[s["link"]]
      text = %(<a href="#{link}" target="_blank" rel="noopener">#{text}</a>) if link
      %(<li id="source-#{i + 1}">#{text}</li>)
    end
    %(<section class="sources" aria-labelledby="sources"><h2 id="sources">Sources</h2><ol>#{rows.join}</ol></section>)
  end
end

Jekyll::Hooks.register(:site, :post_render, priority: :high) { |site| Sources.run(site) }
