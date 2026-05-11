class CreateOffices < ActiveRecord::Migration[8.1]
  def change
    create_table :offices do |t|
      t.string :name
      t.integer :office_type, default: 0 

      t.timestamps
    end
  end
end
