class CreateHelpRequests < ActiveRecord::Migration[8.1]
  def change
    create_table :help_requests do |t|
      t.references :student, null: false, foreign_key: true
      t.string :topic
      t.text :description
      t.string :status

      t.timestamps
    end
  end
end
