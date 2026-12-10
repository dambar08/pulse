class CreateNotifications < ActiveRecord::Migration[8.1]
  def change
    create_table :notifications do |t|
      t.belongs_to :user, foreign_key: true, null: false, index: false
      t.string :action
      t.belongs_to :notifiable, polymorphic: true
      t.jsonb :json_data
      t.datetime :notified_at
      t.datetime :read_at
      t.timestamps
    end

    add_index :notifications, :created_at
    add_index :notifications, [ :notifiable_id, :notifiable_type, :action ]
    add_index :notifications, [ :user_id, :notifiable_id, :notifiable_type, :action ], unique: true, where: "(action IS NOT NULL)"
    add_index :notifications, [ :user_id, :notifiable_id, :notifiable_type ], unique: true, where: "(action IS NULL)"
    add_index :notifications, :user_id, where: "(read_at IS NOT NULL)"
  end
end
