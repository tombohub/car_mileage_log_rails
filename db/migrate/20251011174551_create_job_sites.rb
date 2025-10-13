class CreateJobSites < ActiveRecord::Migration[8.0]
  def change
    create_table :job_sites do |t|
      t.string :name
      t.string :address

      t.timestamps
    end
  end
end
