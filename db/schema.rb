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

ActiveRecord::Schema[8.1].define(version: 2025_11_14_140813) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "addresses", force: :cascade do |t|
    t.bigint "client_id", null: false
    t.bigint "comuna_id"
    t.string "conjunto_residencial"
    t.datetime "created_at", null: false
    t.string "detalle"
    t.datetime "updated_at", null: false
    t.index ["client_id"], name: "index_addresses_on_client_id"
    t.index ["comuna_id"], name: "index_addresses_on_comuna_id"
  end

  create_table "clients", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.string "rut"
    t.datetime "updated_at", null: false
  end

  create_table "comunas", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.bigint "region_id", null: false
    t.datetime "updated_at", null: false
    t.index ["region_id"], name: "index_comunas_on_region_id"
  end

  create_table "deliveries", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "delivered_at"
    t.bigint "invoice_id", null: false
    t.string "recipient_name"
    t.string "recipient_rut"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["invoice_id"], name: "index_deliveries_on_invoice_id"
    t.index ["user_id"], name: "index_deliveries_on_user_id"
  end

  create_table "invoices", force: :cascade do |t|
    t.bigint "address_id", null: false
    t.bigint "client_id", null: false
    t.datetime "created_at", null: false
    t.date "fecha_vencimiento"
    t.decimal "monto"
    t.string "status", default: "pendiente"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["address_id"], name: "index_invoices_on_address_id"
    t.index ["client_id"], name: "index_invoices_on_client_id"
    t.index ["user_id"], name: "index_invoices_on_user_id"
  end

  create_table "regions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "roles", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "name"
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.bigint "role_id", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
    t.index ["role_id"], name: "index_users_on_role_id"
  end

  add_foreign_key "addresses", "clients"
  add_foreign_key "addresses", "comunas"
  add_foreign_key "comunas", "regions"
  add_foreign_key "deliveries", "invoices"
  add_foreign_key "deliveries", "users"
  add_foreign_key "invoices", "addresses"
  add_foreign_key "invoices", "clients"
  add_foreign_key "invoices", "users"
  add_foreign_key "users", "roles"
end
