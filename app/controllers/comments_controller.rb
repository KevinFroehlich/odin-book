class CommentsController < ApplicationController
  def create
    @post = Post.find(params[:post_id])
    @comment = @post.comments.build(comment_params)
    @comment.commenter = current_user

    if @comment.save
      redirect_to @post
    else
      render "posts/show"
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
  private
  def comment_params
    params.expect([ comment: [ :body ] ])
  end
end
