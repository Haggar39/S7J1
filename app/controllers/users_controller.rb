class UsersController < ApplicationController

  before_action :authenticate_user!
  before_action :only_current_user

  def show
    @user = User.find(params[:id])
  end

  private

  def only_current_user

    if current_user.id != params[:id].to_i
      redirect_to root_path
    end

  end

end