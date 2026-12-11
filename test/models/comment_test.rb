require "test_helper"

class CommentTest < ActiveSupport::TestCase
  test "should belong to a commenter" do
    comment = comments(:one)

    assert_equal users(:one), comment.commenter
  end

   test "should belong to a commenter" do
    comment = comments(:one)

    assert_equal posts(:one), comment.commentable
  end
end
