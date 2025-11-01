class CreateSkills < ActiveRecord::Migration[8.0]
  def change
    create_table :skills do |t|
      t.string :name
      t.references :category, null: false, foreign_key: true
      t.integer :percent

      t.timestamps
    end
  end
end
