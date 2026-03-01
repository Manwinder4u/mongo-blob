class PostsController < ApplicationController
  def create
    user = User.find(params[:user_id])
    post = user.posts.create!(posts_params)

    UserSearchIndex.index(user)

    render json: post, status: :created
  end

  def index
    user = User.find(params[:user_id])
    render json: user.posts.order_by(created_at: :desc)
  end

  private

  def posts_params
    params.require(:post).permit(:title, :body, :published)
  end
end
