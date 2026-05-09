# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_05_09_183016) do
  create_table "loans", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.date "disbursed_on", null: false
    t.decimal "monthly_interest_rate", precision: 6, scale: 4, null: false
    t.text "notes"
    t.decimal "principal", precision: 12, scale: 2, null: false
    t.integer "term_months", null: false
    t.decimal "total_amount", precision: 12, scale: 2, null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["user_id"], name: "index_loans_on_user_id"
  end

  create_table "payments", force: :cascade do |t|
    t.decimal "amount", precision: 12, scale: 2, null: false
    t.datetime "created_at", null: false
    t.integer "loan_id", null: false
    t.text "notes"
    t.date "paid_on", null: false
    t.datetime "updated_at", null: false
    t.index ["loan_id", "paid_on"], name: "index_payments_on_loan_id_and_paid_on"
    t.index ["loan_id"], name: "index_payments_on_loan_id"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email"
    t.string "name", null: false
    t.string "phone"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "loans", "users"
  add_foreign_key "payments", "loans"
end
