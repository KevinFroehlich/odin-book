class CreateProfiles < ActiveRecord::Migration[8.1]
  def change
    create_table :profiles do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name
      t.string :country
      t.integer :postal_code
      t.string :gender

      t.timestamps
    end
  end
end
