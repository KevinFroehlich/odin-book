class User < ApplicationRecord
  after_create :send_welcome_email

  has_many :sent_follow_requests, foreign_key: :follower_id, class_name: "FollowRequest"
  has_many :received_follow_requests, foreign_key: :followed_id, class_name: "FollowRequest"

  has_many :posts, foreign_key: :creator_id

  has_many :likes, foreign_key: :liker_id

  has_many :comments, foreign_key: :commenter_id
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable, :omniauthable,
         omniauth_providers: [ :google_oauth2 ]

private
  def send_welcome_email
    UserMailer.with(user: self).welcome_email.deliver_now
  end
end
