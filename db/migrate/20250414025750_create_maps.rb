class CreateMaps < ActiveRecord::Migration[8.0]
  def change
    create_table :maps do |t|
      t.string :name
      t.float :latitude
      t.float :longitude
      t.text :description

      t.timestamps
    end
  end
end
