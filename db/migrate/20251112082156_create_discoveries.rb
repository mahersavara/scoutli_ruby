class CreateDiscoveries < ActiveRecord::Migration[8.1]
  def change
    create_table :discoveries do |t|
      t.string :name
      t.text :description
      t.string :street_address
      t.string :district
      t.string :city
      t.string :country
      t.float :latitude
      t.float :longitude
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
