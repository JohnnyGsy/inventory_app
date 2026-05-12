class RenameOfficesToUnits < ActiveRecord::Migration[8.1]
  def change
    rename_table :offices, :units
    rename_column :users, :office_id, :unit_id
    rename_column :items, :office_id, :unit_id
    # Якщо ви використовували office_type в переліках:
    rename_column :units, :office_type, :unit_type
  end
end
