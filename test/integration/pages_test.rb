require "test_helper"

class PagesTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers
  setup do
    sign_in users(:one)
  end
  test "should get homepage" do
    get root_path
    assert_response :success
  end

  test "should get posts index" do
    get posts_path
    assert_response :success
  end

  test "should get users index" do
    get users_index_path
    assert_response :success
  end

  test "should get current user's show page" do
    get users_show_path
    assert_response :success
  end

  test "should get the post show page" do
    get post_path(posts(:one))
    assert_response :success
  end

  test "should get the new post page" do
    get new_post_path
    assert_response :success
  end
   test "should get the new picture post page" do
    get new_picture_path
    assert_response :success
  end

   test "should get the new profile page" do
    get new_profile_path
    assert_response :success
  end
   test "should get the show profile page" do
    get profile_path(profiles(:one))
    assert_response :success
  end

  test "should get the profile edit page" do
    get edit_profile_path(profiles(:two))
    assert_response :success
  end
  test "should get the post edit page" do
    get edit_post_path(posts(:one))
    assert_response :success
  end
  test "should get the picture edit page" do
    get edit_picture_path(pictures(:one))
    assert_response :success
  end
end
