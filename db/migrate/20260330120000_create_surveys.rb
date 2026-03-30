class CreateSurveys < ActiveRecord::Migration[8.0]
  def change
    create_table :surveys do |t|
      t.string :name

      t.timestamps
    end

    create_table :questions do |t|
      t.belongs_to :survey, null: false, foreign_key: true
      t.text :content
      t.integer :position, null: false

      t.timestamps
    end

    add_index :questions, [:survey_id, :position], unique: true
  end
end
