class CreateSubscriptions < ActiveRecord::Migration[8.0]
  def change
    create_table :subscriptions do |t|
      t.references :user, null: false, foreign_key: true
      t.string :status, null: false, default: 'active'
      t.string :level, null: false, default: 'lite'

      t.timestamps
    end

    add_index :subscriptions, :status
    add_index :subscriptions, :level
  end
end
