class ArticlesController < ApplicationController
  before_action :set_aricle, only: %i(show edit update destroy)
  before_action :require_user, except: %i(show index)
  before_action :require_same_user, only: %i(edit update destroy)
  def index
    @articles = Article.paginate(page: params[:page], per_page: 5)
  end
  def show
    
  end

  def edit
    
  end

  def update
    if @article.update(article_params)
      redirect_to @article, notice: "Article updated successfully"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def new
    @article = Article.new
  end

  def create
    @article = Article.new(article_params)
    @article.user = current_user
    if @article.save
      redirect_to @article, notice: "Article was created successfully"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    @article.destroy
    flash[:notice] = "Article deleted successfully"
    redirect_to articles_path
  end

  private
  
  def set_aricle
    @article = Article.find(params[:id])
  end

  def article_params
    params.require(:article).permit(:title, :description)
  end

  def require_same_user
    return if current_user.admin?
    if current_user != @article.user
      flash[:alert] = "You can only edit or delete your own article"
      redirect_to @article
    end
  end
end
