class CreateItems < ActiveRecord::Migration[8.1]
  def change
    create_table :items do |t|
      t.string :name
      t.text :description
      t.string :serial_number
      t.references :office, null: false, foreign_key: true
      t.jsonb :custom_properties, default: {}

      t.timestamps
    end
  end
end
