class RenameActivatationDigestToActivationDigestInUsers < ActiveRecord::Migration[8.1]
  def change
    rename_column :users, :activatation_digest, :activation_digest
  end
end
