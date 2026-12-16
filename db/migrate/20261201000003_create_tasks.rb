class CreateTasks < ActiveRecord::Migration[8.0]
  def change
    create_table :tasks do |t|
      t.references :project, null: false, foreign_key: true
      t.string :title, null: false
      t.datetime :completed_at
      t.references :completed_by, foreign_key: { to_table: :users }
      t.timestamps
    end
    add_index :tasks, %i[ project_id completed_at ]
  end
end
