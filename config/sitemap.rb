# 검색엔진에 알려 줄 주소 목록. 배포할 때 rake sitemap:refresh 로 만들어진다
SitemapGenerator::Sitemap.default_host = "https://www.anti-kb.info"

SitemapGenerator::Sitemap.create(include_root: false) do
  boards = [Report, Compliment, Propose, AdModel, Notice, Faq, User]

  add root_path, lastmod: boards.filter_map { |model| model.where(enable: true).maximum(:updated_at) }.max

  boards.each do |model|
    records = model.where(enable: true)

    add polymorphic_path(model), lastmod: records.maximum(:updated_at)
    records.find_each { |record| add polymorphic_path(record), lastmod: record.updated_at }
  end

  add articles_path, lastmod: Article.where(enable: true).maximum(:updated_at)
  add new_user_registration_path, lastmod: nil
  add intro_index_path, lastmod: nil
  add new_improve_path, lastmod: nil
end
