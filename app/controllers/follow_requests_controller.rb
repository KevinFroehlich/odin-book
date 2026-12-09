class FollowRequestsController < ApplicationController
  def create
    @request = current_user.sent_follow_requests.build(followed_id: params[:followed_id])
    if @request.save
      redirect_to users_index_path
    else
      flash[:error] = "Request couldn't get sent."
    end
  end

  def accept
    @request = current_user.received_follow_requests.find_by(follower_id: params[:id])
    @request.accepted!
    redirect_to users_index_path
  end

  def rejected
    @request = current_user.received_follow_requests.find_by(follower_id: params[:id])
    @request.declined!
    redirect_to users_index_path
  end
end
