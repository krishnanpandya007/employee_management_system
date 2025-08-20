class CreateEvaluations < ActiveRecord::Migration[8.0]
  def change
    create_table :evaluations do |t|
      t.integer :rating_given
      t.text :comment
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
