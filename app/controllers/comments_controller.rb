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
  private
  def comment_params
    params.expect([ comment: [ :body ] ])
  end
end
