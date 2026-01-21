class AddActivationFieldsToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :activated, :boolean, default: false, null: false
    add_column :users, :activated_at, :datetime
    add_column :users, :activated_sent_at, :datetime
  end
end
