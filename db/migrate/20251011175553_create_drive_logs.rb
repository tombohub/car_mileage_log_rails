class CreateDriveLogs < ActiveRecord::Migration[8.0]
  def change
    create_table :drive_logs do |t|
      t.date :date
      t.integer :start_km
      t.integer :end_km
      t.string :status

      t.timestamps
    end
  end
end
