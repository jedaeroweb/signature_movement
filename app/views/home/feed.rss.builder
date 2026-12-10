xml.instruct! :xml, :version => "1.0"
xml.rss :version => "2.0", "xmlns:atom" => "http://www.w3.org/2005/Atom", "xmlns:dc" => "http://purl.org/dc/elements/1.1/" do
  xml.channel do
    xml.title t(:application_name)
    xml.description t(:meta_description)
    xml.link t(:site_full_url)
    xml.language I18n.locale.to_s
    xml.tag! "atom:link", :href => "#{t(:site_full_url)}/feed?format=rss", :rel => "self", :type => "application/rss+xml"

    (@reports + @compliments + @users).sort_by(&:created_at).reverse.each do |record|
      url = absolute_site_url(polymorphic_path(record))

      xml.item do
        xml.title record.is_a?(User) ? "#{record.name}님의 서명" : record.title
        xml.link url
        xml.guid url
        xml.pubDate record.created_at.rfc822
        xml.tag! "dc:creator", record.is_a?(User) ? record.name : author_name(record)
        xml.description seo_text(record.is_a?(User) ? record.description : record.content, 1000)
      end
    end
  end
end
