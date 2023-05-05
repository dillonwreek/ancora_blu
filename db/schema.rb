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

ActiveRecord::Schema[7.0].define(version: 2023_05_05_191401) do
  create_table "active_storage_attachments", force: :cascade do |t|
    t.string "name", null: false
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.text "metadata"
    t.string "service_name", null: false
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.datetime "created_at", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "api_tokens", force: :cascade do |t|
    t.integer "user_id", null: false
    t.text "token", null: false
    t.boolean "active", default: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_api_tokens_on_user_id"
  end

  create_table "assets", force: :cascade do |t|
    t.string "filename"
    t.integer "size"
    t.string "extension"
    t.string "file_type"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "file_url"
  end

  create_table "bisca_files", force: :cascade do |t|
    t.string "name"
    t.string "filename"
    t.integer "size"
    t.string "extension"
    t.string "file_type"
    t.text "description"
    t.string "file"
    t.string "name_clean"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "famiglia_files", force: :cascade do |t|
    t.string "name"
    t.integer "size"
    t.string "extension"
    t.string "file_type"
    t.text "description"
    t.string "file"
    t.string "name_clean"
    t.string "owner"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "filename"
  end

  create_table "media", force: :cascade do |t|
    t.string "name"
    t.integer "size"
    t.string "extension"
    t.string "file_type"
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "file"
    t.text "name_clean"
    t.string "owner", default: "public"
  end

  create_table "media_playlists", id: false, force: :cascade do |t|
    t.integer "playlist_id", null: false
    t.integer "medium_id", null: false
    t.index ["medium_id"], name: "index_media_playlists_on_medium_id"
    t.index ["playlist_id"], name: "index_media_playlists_on_playlist_id"
  end

  create_table "playlists", force: :cascade do |t|
    t.string "name"
    t.integer "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_playlists_on_user_id"
  end

  create_table "private_files", force: :cascade do |t|
    t.string "filename"
    t.integer "size"
    t.string "extension"
    t.string "file_type"
    t.text "description"
    t.string "file"
    t.string "name_clean"
    t.string "owner"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "name"
  end

  create_table "uploadeds", force: :cascade do |t|
    t.string "name"
    t.string "name_clean"
    t.text "description"
    t.string "file"
    t.string "filename"
    t.string "extension"
    t.string "owner"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "famiglia"
    t.boolean "bisca"
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "api_tokens", "users"
  add_foreign_key "media_playlists", "media"
  add_foreign_key "media_playlists", "playlists"
  add_foreign_key "playlists", "users"
end
