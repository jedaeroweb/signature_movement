class Admin::BanksController < Admin::AdminController
  before_action :set_bank, only: [:show, :edit, :update, :destroy]

  # GET /admin/ad_models
  # GET /admin/ad_models.json
  def index
    params[:per_page] = 10 unless params[:per_page].present?

    @admin_banks = Bank.order('id desc').page(params[:page]).per(params[:per_page])

    respond_to do |format|
      format.html # index.html.erb
      format.json { render json: @admin_banks }
    end
  end

  # GET /admin/ad_models/1
  # GET /admin/ad_models/1.json
  def show
    respond_to do |format|
      format.html # show.html.erb
      format.json { render json: @admin_bank }
    end
  end

  # GET /admin/ad_models/new
  # GET /admin/ad_models/new.json
  def new
    @admin_bank = Bank.new

    respond_to do |format|
      format.html # new.html.erb
      format.json { render json: @admin_bank }
    end
  end

  # GET /admin/ad_models/1/edit
  def edit
  end

  # POST /admin/ad_models
  # POST /admin/ad_models.json
  def create
    @admin_bank = Bank.new(bank_params)

    respond_to do |format|
      if @admin_bank.save
        format.html { redirect_to admin_bank_path(@admin_bank), notice: t(:bank, scope: [:activerecord, :models]) + t(:message_success_create)}
        format.json { render json: @admin_bank, status: :created, location: @admin_bank }
      else
        format.html { render action: "new", status: :unprocessable_content }
        format.json { render json: @admin_bank.errors, status: :unprocessable_content }
      end
    end
  end

  # PUT /admin/ad_models/1
  # PUT /admin/ad_models/1.json
  def update
    respond_to do |format|
      if @admin_bank.update(bank_params)
        format.html { redirect_to admin_bank_path(@admin_bank), notice: t(:bank, scope: [:activerecord, :models]) + t(:message_success_update)}
        format.json { head :no_content }
      else
        format.html { render action: "edit", status: :unprocessable_content }
        format.json { render json: @admin_bank.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /admin/ad_models/1
  # DELETE /admin/ad_models/1.json
  def destroy
    @admin_bank.destroy

    respond_to do |format|
      format.html { redirect_to admin_banks_path }
      format.json { head :no_content }
    end
  end

  private
  # Use callbacks to share common setup or constraints between actions.
  def set_bank
    @admin_bank = Bank.find(params[:id])
  end

  # Never trust parameters from the scary internet, only allow the white list through.
  def bank_params
    params.require(:bank).permit(:title, :enable)
  end
end
