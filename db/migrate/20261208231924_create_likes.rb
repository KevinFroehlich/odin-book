class CreateLikes < ActiveRecord::Migration[8.1]
  def change
    create_table :likes do |t|
      t.timestamps
      t.references :post, null: false, foreign_key: true
      t.references :liker, null: false, foreign_key: { to_table: :users }
    end
  end
end
