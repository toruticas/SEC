# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# Note that this schema.rb definition is the authoritative source for your
# database schema. If you need to create the application database on another
# system, you should be using db:schema:load, not running all the migrations
# from scratch. The latter is a flawed and unsustainable approach (the more migrations
# you'll amass, the slower it'll run and the greater likelihood for issues).
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema.define(version: 20170724045722) do

  create_table "admins", force: :cascade do |t|
    t.string   "email",                  default: "", null: false
    t.string   "encrypted_password",     default: "", null: false
    t.string   "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.integer  "sign_in_count",          default: 0,  null: false
    t.datetime "current_sign_in_at"
    t.datetime "last_sign_in_at"
    t.string   "current_sign_in_ip"
    t.string   "last_sign_in_ip"
    t.datetime "created_at",                          null: false
    t.datetime "updated_at",                          null: false
    t.index ["email"], name: "index_admins_on_email", unique: true
    t.index ["reset_password_token"], name: "index_admins_on_reset_password_token", unique: true
  end

  create_table "ahoy_events", force: :cascade do |t|
    t.integer  "visit_id"
    t.integer  "user_id"
    t.string   "name"
    t.text     "properties"
    t.datetime "time"
    t.index ["name", "time"], name: "index_ahoy_events_on_name_and_time"
    t.index ["user_id", "name"], name: "index_ahoy_events_on_user_id_and_name"
    t.index ["visit_id", "name"], name: "index_ahoy_events_on_visit_id_and_name"
  end

  create_table "articles", force: :cascade do |t|
    t.string   "title"
    t.text     "body"
    t.string   "avatar"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "edition_images", force: :cascade do |t|
    t.string   "image"
    t.integer  "edition_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string   "link"
    t.index ["edition_id"], name: "index_edition_images_on_edition_id"
  end

  create_table "editions", force: :cascade do |t|
    t.string   "name"
    t.integer  "edition"
    t.datetime "start_at"
    t.datetime "end_at"
    t.text     "address"
    t.string   "fb_link"
    t.string   "in_link"
    t.string   "mail_link"
    t.string   "eesc_link"
    t.datetime "created_at",          null: false
    t.datetime "updated_at",          null: false
    t.text     "gratitude"
    t.string   "inscription_link"
    t.boolean  "inscription_visible"
    t.string   "partners_banner"
    t.string   "youtube_id"
  end

  create_table "event_categories", force: :cascade do |t|
    t.string   "name"
    t.integer  "edition_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["edition_id"], name: "index_event_categories_on_edition_id"
  end

  create_table "events", force: :cascade do |t|
    t.string   "name"
    t.string   "image"
    t.string   "brief"
    t.text     "description"
    t.datetime "start_at"
    t.datetime "end_at"
    t.integer  "edition_id"
    t.integer  "event_category_id"
    t.datetime "created_at",        null: false
    t.datetime "updated_at",        null: false
    t.integer  "category"
    t.index ["edition_id"], name: "index_events_on_edition_id"
    t.index ["event_category_id"], name: "index_events_on_event_category_id"
  end

  create_table "galleries", force: :cascade do |t|
    t.string   "image"
    t.integer  "edition_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string   "height"
    t.string   "width"
    t.index ["edition_id"], name: "index_galleries_on_edition_id"
  end

  create_table "information", force: :cascade do |t|
    t.string   "title"
    t.string   "image"
    t.text     "description"
    t.boolean  "is_main"
    t.integer  "edition_id"
    t.datetime "created_at",  null: false
    t.datetime "updated_at",  null: false
    t.index ["edition_id"], name: "index_information_on_edition_id"
  end

  create_table "partners", force: :cascade do |t|
    t.string   "name"
    t.string   "logo"
    t.string   "link"
    t.text     "description"
    t.integer  "rowsize"
    t.integer  "colsize"
    t.integer  "edition_id"
    t.datetime "created_at",  null: false
    t.datetime "updated_at",  null: false
  end

  create_table "supporters", force: :cascade do |t|
    t.string   "image"
    t.integer  "edition_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["edition_id"], name: "index_supporters_on_edition_id"
  end

  create_table "visits", force: :cascade do |t|
    t.string   "visit_token"
    t.string   "visitor_token"
    t.string   "ip"
    t.text     "user_agent"
    t.text     "referrer"
    t.text     "landing_page"
    t.integer  "user_id"
    t.string   "referring_domain"
    t.string   "search_keyword"
    t.string   "browser"
    t.string   "os"
    t.string   "device_type"
    t.integer  "screen_height"
    t.integer  "screen_width"
    t.string   "country"
    t.string   "region"
    t.string   "city"
    t.string   "postal_code"
    t.decimal  "latitude"
    t.decimal  "longitude"
    t.string   "utm_source"
    t.string   "utm_medium"
    t.string   "utm_term"
    t.string   "utm_content"
    t.string   "utm_campaign"
    t.datetime "started_at"
    t.index ["user_id"], name: "index_visits_on_user_id"
    t.index ["visit_token"], name: "index_visits_on_visit_token", unique: true
  end

end
