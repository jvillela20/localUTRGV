class CreateSolidCacheEntries < ActiveRecord::Migration[8.0]
  def change
    create_table :solid_cache_entries do |t|
      t.string :key, null: false
      t.string :key_hash, null: false
      t.text :value
      t.datetime :expires_at
      t.timestamps
    end

    add_index :solid_cache_entries, :key_hash, unique: true
    add_index :solid_cache_entries, :expires_at
  end
end
