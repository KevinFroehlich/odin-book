class LikesController < ApplicationController
  def create
    @post = find_post
    @like = @post.likes.build(liker: current_user)
    if @like.save
      redirect_to @post
    else
      render :new, status: :unprocessable_entity
    end
  end
  private
  def find_post
    if params[:post_id]
      Post.find(params[:post_id])
    else
      Picture.find(params[:picture_id])
    end
  end
end
