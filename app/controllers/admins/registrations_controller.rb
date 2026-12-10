class Admins::RegistrationsController < Devise::RegistrationsController
  before_action :authenticate_admin!
  layout :layout
  # GET /admins
  # GET /admins.json
  def index
  end

  def new
  end

  def edit
  end

  # POST /users
  # POST /users.json
  def create
  end

  protected

  def account_update_params
    params.require(:admin).permit(:name, :email, :password, :password_confirmation, :current_password, user_pictures_attributes: [:id, :picture])
  end

  private

  # 로그인한 관리자가 쓰는 화면은 관리자 메뉴가 있는 레이아웃을 사용
  def layout
    %w[edit update].include?(action_name) ? 'admin/application' : 'admin/login'
  end
end
