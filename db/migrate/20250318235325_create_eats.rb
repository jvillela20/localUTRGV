class CreateEats < ActiveRecord::Migration[8.0]
  def change
    create_table :eats do |t|
      t.string :name
      t.string :address
      t.string :category
      t.text :description

      t.timestamps
    end
  end
end
