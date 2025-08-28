class UsersController < ApplicationController
  before_action :set_user, only: %i(edit update show destroy)
  before_action :require_user, except: %i(show index)
  before_action :require_same_user, except: %i(show index)
  def index
    @users = User.all
  end
  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    if @user.save
      session[:user_id] = @user.id
      redirect_to articles_path, notice: "Welcome to blog app #{@user.username}. You have successfully signed up"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    
  end

  def update
    if @user.update(user_params)
      redirect_to @user, notice: "Your account was successfully updated"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def show
    @articles = @user.articles
  end

  def destroy
    @user.destroy
    session[:user_id] = nil if current_user == @user
    redirect_to articles_path, notice: "Account and all associated articles deleted successfully"
  end

  private

  def user_params
    params.require(:user).permit(:username, :password, :email)
  end

  def set_user
    @user = User.find(params[:id])
  end

  def require_same_user
    if current_user != @user
      flash[:alert] = "You can only edit your account"
      redirect_to @user
    end
  end
end
