class AddUniqueIndexToPollsTitle < ActiveRecord::Migration[8.1]
  def change
    add_index :polls, :title, unique: true
  end
end
