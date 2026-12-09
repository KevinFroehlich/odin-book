class AddEnumToFollowRequests < ActiveRecord::Migration[8.1]
  def change
    add_column :follow_requests, :status, :integer, default: 0, null: false
  end
end
