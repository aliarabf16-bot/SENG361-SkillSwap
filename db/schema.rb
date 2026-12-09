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

ActiveRecord::Schema[8.1].define(version: 2026_12_09_180323) do
  create_table "help_requests", force: :cascade do |t|
    t.integer "student_id", null: false
    t.string "topic"
    t.text "description"
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["student_id"], name: "index_help_requests_on_student_id"
  end

  create_table "learning_sessions", force: :cascade do |t|
    t.integer "skill_id", null: false
    t.integer "help_request_id", null: false
    t.datetime "scheduled_at"
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["help_request_id"], name: "index_learning_sessions_on_help_request_id"
    t.index ["skill_id"], name: "index_learning_sessions_on_skill_id"
  end

  create_table "skills", force: :cascade do |t|
    t.integer "student_id", null: false
    t.string "name"
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["student_id"], name: "index_skills_on_student_id"
  end

  create_table "students", force: :cascade do |t|
    t.string "name"
    t.string "email"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "help_requests", "students"
  add_foreign_key "learning_sessions", "help_requests"
  add_foreign_key "learning_sessions", "skills"
  add_foreign_key "skills", "students"
end
