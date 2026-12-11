class PicturesController < ApplicationController
  def show
    @picture = Picture.find(params[:id])
    @newComment = Comment.new
  end

  def new
    @picture = Picture.new
  end

  def create
    @picture = current_user.pictures.build(picture_params)

    if @picture.save
      redirect_to @picture
    else
      puts @picture.errors.full_messages
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @picture = Picture.find(params[:id])
  end

  def update
    @picture = Picture.find(params[:id])

    if @picture.update(picture_params)
      redirect_to @picture
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @picture = Picture.find(params[:id])
    @picture.destroy!
    redirect_to posts_path
  end

  private
  def picture_params
    params.expect([ picture: [ :pic, :title ] ])
  end
end
