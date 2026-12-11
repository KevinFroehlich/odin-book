class ProfilesController < ApplicationController
  def show
    @profile = current_user.profile
  end

  def new
    @profile = Profile.new
  end
  def create
    @profile = current_user.build_profile(profile_params)

    if @profile.save
      redirect_to @profile
    else
      render :new, status: :unprocessable_entity, notice: "Couldn't create the Profile."
    end
  end

  def edit
    @profile = current_user.profile
  end

  def update
    @profile = current_user.profile
    if @profile.update(profile_params)
      redirect_to @profile
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @profile = current_user.profile
    @profile.destroy!
    redirect_to users_show_path(current_user)
  end

  private
  def profile_params
    params.expect([ profile: [ :name, :country, :gender, :avatar, :postal_code ] ])
  end
end
