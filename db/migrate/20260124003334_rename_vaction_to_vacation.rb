class RenameVactionToVacation < ActiveRecord::Migration[8.1]
  def change
    rename_table :vactions, :vacations
  end
end
