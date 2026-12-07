class CreateAccounts < ActiveRecord::Migration[8.1]
  def change
    create_table :accounts do |t|
      t.references :user, null: false, index: { unique: true }
      t.string :name
      t.string :default_currency, null: false, default: "USD"
      t.timestamps
    end
  end
end
