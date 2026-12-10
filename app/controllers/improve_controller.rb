require "net/http"
require "uri"
require "json"

class ImproveController < ApplicationController
  # 개선안은 작성자 정보가 없으므로 수정, 삭제는 관리자만
  before_action :authenticate_admin!, only: [:edit, :update, :destroy]
  before_action :set_improve, only: [:show, :edit, :update, :destroy]

  def initialize(*params)
    super(*params)
    @controller_name=t('activerecord.models.improve')
    @title=@controller_name
  end
  # GET /improve
  # GET /improve.json
  def index
    @improve = Improve.where(enable: true)

    respond_to do |format|
      format.html { redirect_to new_improve_path } # 공개 목록은 없음
      format.json { render json: @improve }
    end
  end

  # GET /improve/1
  # GET /improve/1.json
  def show
    ensure_visible!(@improve)
    respond_to do |format|
      format.html # show.html.erb
      format.json { render json: @improve }
    end
  end

  # GET /improve/new
  # GET /improve/new.json
  def new
    @improve = Improve.new

    respond_to do |format|
      format.html # new.html.erb
      format.json { render json: @improve }
    end
  end

  # GET /improve/1/edit
  def edit
  end

  # POST /improve
  # POST /improve.json
  def create
    @improve = Improve.new(improve_params)

    if Rails.env.production?
      unless verify_turnstile
        flash.now[:alert] = "로봇 차단됨"
        render :new, status: :unprocessable_content and return
      end
    end

    if @improve.save
      redirect_to @improve, notice: '개선안이 등록되었습니다.'
    else
      render :new, status: :unprocessable_content
    end
  end

  # PUT /improve/1
  # PUT /improve/1.json
  def update
    respond_to do |format|
      if @improve.update(improve_params)
        format.html { redirect_to @improve, :notice=> @controller_name + t(:message_success_update)}
        format.json { head :no_content }
      else
        format.html { render action: "edit", status: :unprocessable_content }
        format.json { render json: @improve.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /improve/1
  # DELETE /improve/1.json
  def destroy
    @improve.destroy
    respond_to do |format|
      format.html { redirect_to improve_index_url }
      format.json { head :no_content }
    end
  end

  private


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

    # Use callbacks to share common setup or constraints between actions.
    def set_improve
      @improve = Improve.find(params[:id])
    end

    # Never trust parameters from the scary internet, only allow the white list through.
    def improve_params
      params.require(:improve).permit(:id,:title, :raw_content)
    end
end
