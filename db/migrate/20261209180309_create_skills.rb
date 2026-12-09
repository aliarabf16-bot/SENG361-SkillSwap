class CreateSkills < ActiveRecord::Migration[8.1]
  def change
    create_table :skills do |t|
      t.references :student, null: false, foreign_key: true
      t.string :name
      t.text :description

      t.timestamps
    end
  end
end
