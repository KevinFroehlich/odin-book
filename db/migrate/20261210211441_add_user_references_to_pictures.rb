class AddUserReferencesToPictures < ActiveRecord::Migration[8.1]
  def change
    add_reference :pictures, :creator, null: false, foreign_key: { to_table: :users }
  end
end
