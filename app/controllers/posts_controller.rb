class PostsController < ApplicationController
  def index
    @posts = current_user.posts
    @followed_users_posts = current_user.sent_follow_requests.accepted.map(&:followed).flat_map(&:posts)
  end
  def show
    @post = Post.find(params[:id])
    @newComment = Comment.new
  end
  def new
    @post = Post.new
  end

  def create
    @post = current_user.posts.build(post_params)
    if @post.save
      flash[:success] = "Post created successfully!"
      redirect_to posts_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @post = Post.find(params[:id])
  end

  def update
    @post = Post.find(params[:id])
    if @post.update(post_params)
      redirect_to @post
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private
  def post_params
    params.expect([ post: [ :head, :body ] ])
  end
end
