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

ActiveRecord::Schema[8.1].define(version: 2026_07_21_235740) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "assignments", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.text "design"
    t.text "requirements"
    t.string "title"
    t.datetime "updated_at", null: false
    t.bigint "user_id"
    t.index ["user_id"], name: "index_assignments_on_user_id"
  end

  create_table "milestone_items", force: :cascade do |t|
    t.boolean "completed"
    t.string "content"
    t.datetime "created_at", null: false
    t.bigint "milestone_id", null: false
    t.datetime "updated_at", null: false
    t.index ["milestone_id"], name: "index_milestone_items_on_milestone_id"
  end

  create_table "milestones", force: :cascade do |t|
    t.bigint "assignment_id", null: false
    t.datetime "created_at", null: false
    t.text "objective"
    t.string "title"
    t.datetime "updated_at", null: false
    t.index ["assignment_id"], name: "index_milestones_on_assignment_id"
  end

  create_table "projects", force: :cascade do |t|
    t.bigint "assignment_id", null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.text "design"
    t.datetime "ended_at"
    t.text "requirements"
    t.datetime "started_at"
    t.string "status"
    t.string "title"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["assignment_id"], name: "index_projects_on_assignment_id"
    t.index ["user_id"], name: "index_projects_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.integer "role", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "assignments", "users"
  add_foreign_key "milestone_items", "milestones"
  add_foreign_key "milestones", "assignments"
  add_foreign_key "projects", "assignments"
  add_foreign_key "projects", "users"
end
