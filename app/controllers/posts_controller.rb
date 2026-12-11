class PostsController < ApplicationController
  def index
    @posts_and_pictures = (current_user.posts.to_a + current_user.pictures.to_a).sort_by(&:created_at).reverse
    @followed_users_posts_and_pictures = (current_user.sent_follow_requests.accepted.map(&:followed).flat_map(&:posts).to_a + current_user.sent_follow_requests.accepted.map(&:followed).flat_map(&:pictures).to_a).sort_by(&:created_at).reverse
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

  def destroy
    @post = Post.find(params[:id])
    @post.destroy!
    redirect_to posts_path
  end

  private
  def post_params
    params.expect([ post: [ :head, :body ] ])
  end
end
