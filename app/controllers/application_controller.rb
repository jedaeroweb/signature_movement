class ApplicationController < ActionController::Base
  layout :layout

  before_action :normalize_seo_query_params
  helper_method :default_meta_tags, :seo_noindex?
  #before_action :set_locale
  before_action :configure_permitted_parameters, if: :devise_controller?


  def default_meta_tags
    title       = @title.presence || t(:default_title)
    title       = "#{title} (#{params[:page].to_i}페이지)" if params[:page].to_i > 1
    description = seo_text(@meta_description).presence || t(controller_name, scope: :meta_descriptions, default: t(:meta_description))
    image       = absolute_site_url(@meta_image.presence || t(:meta_image))
    canonical   = canonical_url_for_current_page

    {
      site: t(:application_name),
      title: title,
      description: description,
      separator: t(:title_separator),
      reverse: true,
      canonical: canonical,
      noindex: seo_noindex?,
      follow: true,
      viewport: 'width=device-width, initial-scale=1',
      og: {
        title: title,
        description: description,
        url: canonical,
        image: image,
        type: @meta_type.presence || 'website',
        site_name: t(:application_name),
        locale: 'ko_KR'
      },
      twitter: {
        card: @meta_image.present? ? 'summary' : 'summary_large_image',
        title: title,
        description: description,
        image: image
      }
    }
  end

  # 내부 링크에 locale 유지
  # 단, 기본 언어는 URL에 붙이지 않음
  def default_url_options(options = {})
    opts = options ? options.dup : {}

    locale = I18n.locale.to_s
    if locale != I18n.default_locale.to_s
      opts[:locale] ||= locale
    end

    opts
  end

  def layout
    if params[:no_layout]
      false
    else
      if params[:popup]
        'popup'
      else
        'application'
      end
    end
  end



  protected

  # 기본 locale 제거 + page=1 제거
  # 예:
  # /products?locale=ko&page=2 -> /products?page=2
  # /products?page=1&locale=en -> /products?locale=en
  def normalize_seo_query_params
    clean = request.query_parameters.deep_dup
    changed = false

    # 기본 locale 제거
    #    if clean["locale"].to_s == I18n.default_locale.to_s
    #  clean.delete("locale")
    #  changed = true
    #end

    # page=1 제거
    if clean["page"].to_s == "1"
      clean.delete("page")
      changed = true
    end

    return unless changed

    uri = URI.parse(request.path)
    uri.query = clean.to_query.presence

    redirect_to uri.to_s, status: :moved_permanently
  end

  # 검색 결과에 나올 필요가 없는 화면
  # 목록의 2페이지부터도 검색엔진이 예전 글을 찾아가는 길이므로 막지 않는다
  def seo_noindex?
    return true if %w[sessions passwords confirmations unlocks].include?(controller_name)
    return true if %w[edit update sign new_comment kbsmind privacy].include?(action_name)
    return true if action_name == 'new' && !%w[registrations improve].include?(controller_name)
    return true if controller_name == 'improve' && action_name == 'show'

    filter_keys = %w[no_layout no_nav popup sort q list_type faq_category_id locale tag tags search_type search keyword order per per_page view user_id flag login_id cell_phone market start_date]

    (request.query_parameters.keys & filter_keys).any?
  end

  # 태그를 뺀 한 줄 설명
  def seo_text(value, length = 155)
    text = value.respond_to?(:to_plain_text) ? value.to_plain_text : Nokogiri::HTML5.fragment(value.to_s).text
    text.squish.truncate(length)
  end

  def absolute_site_url(url)
    url.to_s.match?(%r{\Ahttps?://}) ? url.to_s : "#{t(:site_full_url)}#{url}"
  end
  helper_method :seo_text, :absolute_site_url

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up) { |u| u.permit(:email, :password, :password_confirmation, :remember_me, user_pictures_attributes: [:id, :picture, :_destroy]).except(:roles_admin__attributes) }
    devise_parameter_sanitizer.permit(:account_update) { |u| u.permit(:email, :password, :password_confirmation, :current_password, user_pictures_attributes: [:id, :picture, :_destroy]) }
  end

  # 세션이 아직 없는 첫 방문자는 session id가 nil이라 impressionist가 에러를 내므로 세션 없이 기록
  def session_hash
    super if request.session_options[:id]
  end

  # 안보임(enable=false) 글은 관리자 외에는 404
  def ensure_visible!(record)
    raise ActiveRecord::RecordNotFound unless record.enable || admin_signed_in?
  end

  # 작성자와 관리자만 통과. 레코드를 불러오는 before_action 뒤에 사용할 것
  def authorize_owner!(record, denied_path = { action: :index })
    return if admin_signed_in? || (user_signed_in? && record.user_id == current_user.id)

    redirect_to denied_path, alert: "권한이 없습니다.", status: :see_other
  end

  def admin_signed_in?
    user_signed_in? && current_user.admin?
  end

  def current_admin
    @current_admin ||= current_user if user_signed_in? && current_user.admin?
  end

  def authenticate_admin!(opts = {})
    unless current_admin
      redirect_to new_admin_session_path, alert: "관리자 로그인이 필요합니다."
    end
  end

  helper_method :admin_signed_in?, :current_admin


  # 여러 도메인으로 열려도 대표 주소 하나로 모은다
  # canonical에는 locale(비기본 언어만) + page(2 이상만)만 허용
  # 나머지 sort/filter/q 등은 제거
  def canonical_url_for_current_page
    allowed = {}

    page = params[:page].to_i
    allowed[:page] = page if page > 1

    locale = params[:locale].presence&.to_s
    if locale.present? && locale != I18n.default_locale.to_s
      allowed[:locale] = locale
    end

    uri = URI.parse(t(:site_full_url) + request.path)
    uri.query = allowed.to_query.presence
    uri.to_s
  end

  def current_ability
    @current_ability ||= UserAbility.new(current_user)
  end

  rescue_from CanCan::AccessDenied do |exception|
    redirect_to new_user_session_path, :notice => t(:login_first)
  end


  def verify_turnstile
    token = params["cf-turnstile-response"]
    return false if token.blank?

    uri = URI("https://challenges.cloudflare.com/turnstile/v0/siteverify")
    response = Net::HTTP.post_form(uri, {
      "secret" => ENV["TURNSTILE_SECRET_KEY"],
      "response" => token,
      "remoteip" => request.remote_ip
    })

    json = JSON.parse(response.body)
    json["success"] == true
  end
end
