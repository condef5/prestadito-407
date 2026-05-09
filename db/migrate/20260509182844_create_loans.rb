class CreateLoans < ActiveRecord::Migration[8.1]
  def change
    create_table :loans do |t|
      t.references :user, null: false, foreign_key: true
      t.decimal :principal,             precision: 12, scale: 2, null: false
      t.decimal :monthly_interest_rate, precision: 6,  scale: 4, null: false
      t.integer :term_months,           null: false
      t.decimal :total_amount,          precision: 12, scale: 2, null: false
      t.date    :disbursed_on,          null: false
      t.text    :notes

      t.timestamps
    end
  end
end
