class CreateExperiences < ActiveRecord::Migration[8.0]
  def change
    create_table :experiences do |t|
      t.string :title
      t.string :company
      t.string :start_date
      t.string :end_date
      t.text :description
      t.integer :position_order

      t.timestamps
    end
  end
end
