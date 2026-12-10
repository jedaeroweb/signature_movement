class FaqsController < ApplicationController
  before_action :set_faq, only: [:show]

  def initialize(*params)
    super(*params)
    @controller_name=t('activerecord.models.faq')
    @title=t('activerecord.models.faq')
    @meta_description=t(:meta_description_faq)
  end
  # GET /faqs
  # GET /faqs.json
  def index
    @categoryId=nil
    condition={enable: true}

    @faq_categories = FaqCategory.where(condition)

    if(params[:faq_category_id])
      @categoryId=params[:faq_category_id].to_i

      condition[:faq_category_id]=@categoryId
      @title = FaqCategory.find_by(condition.slice(:enable).merge(id: @categoryId))&.title || @title
    end

    @faq_count = Faq.where(condition).count
    @faqs = Faq.where(condition).with_rich_text_content.order('id desc').page(params[:page]).per(10)

    respond_to do |format|
      format.html # _slide.html.erb
      format.json { render json: {:faqs=>@faqs} }
    end
  end

  # GET /faqs/1
  # GET /faqs/1.json
  def show
    ensure_visible!(@faq)
    @title = @faq.title
    @meta_description = @faq.content.to_plain_text.squish.truncate(160) if @faq.content.present?

    condition={enable: true}

    @faq_categories = FaqCategory.where(condition)

    @categoryId=@faq.faq_category_id
    condition[:faq_category_id]=@categoryId

    @faq_count = Faq.where(condition).count
    # 펼친 항목이 들어 있는 쪽을 보여준다
    page = params[:page] || Faq.where(condition).where('id > ?', @faq.id).count / 10 + 1
    @faqs = Faq.where(condition).with_rich_text_content.order('id desc').page(page).per(10)

    respond_to do |format|
      format.html # _slide.html.erb
      format.json { render json: @faq }
    end
  end

  private
  # Use callbacks to share common setup or constraints between actions.
  def set_faq
    @faq = Faq.find(params[:id])
  end
end
