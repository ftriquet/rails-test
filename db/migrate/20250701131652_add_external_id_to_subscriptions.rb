class AddExternalIdToSubscriptions < ActiveRecord::Migration[8.0]
  def change
    add_column :subscriptions, :external_id, :string
    add_index :subscriptions, :external_id, unique: true
  end
end
