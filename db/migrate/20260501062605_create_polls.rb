class CreatePolls < ActiveRecord::Migration[8.1]
  def change
    create_table :polls do |t|
      t.string :title
      t.text :description
      t.integer :status

      t.timestamps
    end
  end
end
