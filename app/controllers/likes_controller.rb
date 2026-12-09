class LikesController < ApplicationController
  def create
    @post = Post.find(params[:post_id])
    @like = @post.likes.build(liker: current_user)
    if @like.save
      redirect_to posts_path
    else
      render :new, status: :unprocessable_entity
    end
  end
end
