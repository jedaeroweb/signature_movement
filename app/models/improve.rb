class Improve < ApplicationRecord
  attr_reader :raw_content

  has_rich_text :content
  validates_presence_of :title, :content

  # 공개 폼은 raw_content로, 관리자 폼은 content로 본문을 보낸다
  def raw_content=(value)
    @raw_content = value
    self.content = value
  end
end
