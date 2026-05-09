class CreatePayments < ActiveRecord::Migration[8.1]
  def change
    create_table :payments do |t|
      t.references :loan, null: false, foreign_key: true
      t.decimal :amount,  precision: 12, scale: 2, null: false
      t.date    :paid_on, null: false
      t.text    :notes

      t.timestamps
    end

    add_index :payments, [:loan_id, :paid_on]
  end
end
