class CreateEvents < ActiveRecord::Migration[8.0]
  def change
    create_table "events", force: :cascade do |t|
      t.string "title"
      t.text "description"
      t.datetime "date"
      t.string "location"
      t.string "category"
      t.string "organizer"
      t.string "image_url"
      t.datetime "created_at", null: false
      t.datetime "updated_at", null: false
    end
  end
end
