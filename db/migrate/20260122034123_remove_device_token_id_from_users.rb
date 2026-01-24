class RemoveDeviceTokenIdFromUsers < ActiveRecord::Migration[8.1]
  def change
    remove_column :users, :device_tokens_id, :bigint
  end
end
