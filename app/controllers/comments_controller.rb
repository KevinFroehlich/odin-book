class CommentsController < ApplicationController
  def create
    @post = get_post
    @comment = @post.comments.build(comment_params)
    @comment.commenter = current_user

    if @comment.save
      redirect_to @post
    else
      @newComment = @comment
      render "posts/show", status: :unprocessable_entity
    end
  end

  def edit
    @comment = Comment.find(params[:id])
  end

  def update
    @comment = Comment.find(params[:id])
    @post = Post.find(params[:post_id])
    if @comment.update(comment_params)
      redirect_to @post
    else
      flash.now[:error] = "Couldn't save the edits to your comment."
    end
  end

  def destroy
    @comment = Comment.find(params[:id])
    @comment.destroy!
    @post = Post.find(params[:post_id])
    redirect_to @post
  end
  private
  def comment_params
    params.expect([ comment: [ :body ] ])
  end

  def get_post
    if params[:post_id]
      Post.find(params[:post_id])
    else
      Picture.find(params[:picture_id])
    end
  end
end
