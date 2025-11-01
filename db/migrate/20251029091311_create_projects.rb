class CreateProjects < ActiveRecord::Migration[8.0]
  def change
    create_table :projects do |t|
      t.string :title
      t.text :description
      t.string :stack
      t.string :image_url
      t.string :link
      t.boolean :published

      t.timestamps
    end
  end
end
