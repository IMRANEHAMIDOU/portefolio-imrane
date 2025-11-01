class CreateEducations < ActiveRecord::Migration[8.0]
  def change
    create_table :educations do |t|
      t.string :degree
      t.string :school
      t.string :start_year
      t.string :end_year
      t.text :description

      t.timestamps
    end
  end
end
