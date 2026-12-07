class CreateContacts < ActiveRecord::Migration[8.1]
  def change
    create_table :contacts do |t|
      t.belongs_to :user, foreign_key: true, null: false
      t.string :phone, null: false
      t.string :name
      t.string :email
      t.string :company
      t.timestamps
    end
  end
end
