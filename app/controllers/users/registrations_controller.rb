class Users::RegistrationsController < Devise::RegistrationsController
  layout :layout
  before_action -> { @title = @controller_name = '회원정보 수정' }, only: [:edit, :update]
  before_action -> { @title = @controller_name = t(:sign) }, only: [:new, :create]

  def index
    @users = User.order('id desc').page(params[:page]).per(10)

    respond_to do |format|
      format.html # index.html.erb
      format.json { render :json => @notices }
    end
  end

  def show
    @users = User.order('id desc').page(params[:page]).per(10)

    respond_to do |format|
      format.html # index.html.erb
      format.json { render :json => @notices }
    end
  end

  def new
    self.resource = build_resource({})
    resource.user_pictures.build if resource.user_pictures.empty?
    respond_with resource
  end

  def edit
    resource.user_pictures.build if resource.user_pictures.empty?
  end

  # POST /resource
  def create
    build_resource(resource_params)

    if Rails.env.production?
      unless verify_turnstile
        flash.now[:alert] = "로봇 차단됨"
        clean_up_passwords resource
        render :new, status: :unprocessable_content and return
      end
    end

    if resource.save
      if resource.active_for_authentication?
        set_flash_message :notice, :signed_up if is_navigational_format?
        sign_in(resource_name, resource)
        respond_with resource, :location => after_sign_up_path_for(resource)
      else
        set_flash_message :notice, :"signed_up_but_#{resource.inactive_message}" if is_navigational_format?
        expire_session_data_after_sign_in!
        respond_with resource, :location => after_inactive_sign_up_path_for(resource)
      end
    else
      clean_up_passwords resource
      respond_with resource
    end
  end

  def after_sign_up_path_for(resource)
    after_sign_in_path_for(resource)
  end

  # The path used after sign up for inactive accounts. You need to overwrite
  # this method in your own RegistrationsController.
  def after_inactive_sign_up_path_for(resource)
    respond_to?(:root_path) ? root_path : "/"
  end

  # The default url to be used after updating a resource. You need to overwrite
  # this method in your own RegistrationsController.
  def after_update_path_for(resource)
    signed_in_root_path(resource)
  end


  # 서명하기와 회원정보 수정은 사이트 메뉴가 있는 레이아웃을 사용
  def layout
    if params[:no_layout].present?
      false
    elsif %w[new create edit update].include?(action_name)
      'application'
    else
      'user'
    end
  end

  protected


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

  # SNS 회원은 현재 비밀번호 없이도 이메일과 비밀번호를 뺀 나머지를 고칠 수 있다
  def update_resource(resource, params)
    changes_login = params[:password].present? || (params[:email].present? && params[:email] != resource.email)
    return super if !resource.social? || params[:current_password].present? || changes_login

    resource.update_without_password(params.except(:email, :password, :password_confirmation, :current_password))
  end

  def account_update_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation, :current_password, :description, :url, user_pictures_attributes: [:id, :picture, :_destroy])
  end

  private

  def resource_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation, :current_password, :description, :url, user_pictures_attributes: [:id, :picture, :_destroy])
  end
end
