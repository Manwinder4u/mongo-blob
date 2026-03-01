class UsersController < ApplicationController
  def create
    user = User.create!(user_params)
    UserSearchIndex.index(user)

    render json: user, status: :created
  end

  def show
    user = User.find(params[:id])
    render json: user
  end

  private

  def user_params
    params.require(:user).permit(:email, :name)
  end
end
