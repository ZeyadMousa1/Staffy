class CreateCompanies < ActiveRecord::Migration[8.1]
  def change
    create_table :companies do |t|
      t.string :name
      t.string :timezone
      t.integer :start_day

      t.timestamps
    end
  end
end
