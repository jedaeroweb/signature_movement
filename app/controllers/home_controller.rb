class HomeController < ApplicationController
  def index
    set_meta_tags canonical: root_url

    signed_users = User.where(enable: true).where.not(description: nil)
    @user_count = signed_users.count

    case params[:tab]
    when 'notice'
      @notices = Notice.where(enable: true).includes(:user).order('id desc').page(0).per(12)
    when 'article'
      @articles = Article.where(enable: true).order('id desc').page(0).per(12)
    else
      @users = signed_users.includes(:user_pictures).order('id desc').page(params[:page]).per(12)
    end

    @ad_models=AdModel.where(enable: true).order('id desc').page(0).per(5)
    @reports = Report.where(enable: true).includes(:user).order('id desc').page(0).per(5)
    @compliments = Compliment.where(enable: true).includes(:user).order('id desc').page(0).per(5)

    respond_to do |format|
      format.html
      format.json
    end
  end

  def kbsmind
    @title='KB 임직원의 마음'
    @meta_description='일하기 짜증나고 횡령할꺼 찾아야되는데 거지새끼들이 자꾸 대출해달라고 오네?'

    respond_to do |format|
      format.html { render layout: layout}
    end
  end

  def privacy

  end

  def feed
    @reports = Report.where(:enable=>true).order(id: :desc).limit(50)
    @compliments = Compliment.where(:enable=>true).order(id: :desc).limit(50)
    @users = User.where(:enable=>true).order(id: :desc).limit(50)
    respond_to do |format|
      format.rss { render :layout => false }
    end
  end
end
