# frozen_string_literal: true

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

ActiveRecord::Schema[7.0].define(version: 20_250_829_230_425) do
  create_table 'active_storage_attachments', force: :cascade do |t|
    t.string 'name', null: false
    t.string 'record_type', null: false
    t.bigint 'record_id', null: false
    t.bigint 'blob_id', null: false
    t.datetime 'created_at', null: false
    t.index ['blob_id'], name: 'index_active_storage_attachments_on_blob_id'
    t.index %w[record_type record_id name blob_id], name: 'index_active_storage_attachments_uniqueness',
                                                    unique: true
  end

  create_table 'active_storage_blobs', force: :cascade do |t|
    t.string 'key', null: false
    t.string 'filename', null: false
    t.string 'content_type'
    t.text 'metadata'
    t.string 'service_name', null: false
    t.bigint 'byte_size', null: false
    t.string 'checksum'
    t.datetime 'created_at', null: false
    t.index ['key'], name: 'index_active_storage_blobs_on_key', unique: true
  end

  create_table 'active_storage_variant_records', force: :cascade do |t|
    t.bigint 'blob_id', null: false
    t.string 'variation_digest', null: false
    t.index %w[blob_id variation_digest], name: 'index_active_storage_variant_records_uniqueness', unique: true
  end

  create_table 'availabilities', force: :cascade do |t|
    t.integer 'venue_id', null: false
    t.datetime 'starts_at'
    t.datetime 'ends_at'
    t.boolean 'bookable'
    t.datetime 'created_at', null: false
    t.datetime 'updated_at', null: false
    t.index ['venue_id'], name: 'index_availabilities_on_venue_id'
  end

  create_table 'bookings', force: :cascade do |t|
    t.integer 'user_id', null: false
    t.integer 'venue_id', null: false
    t.datetime 'starts_at'
    t.datetime 'ends_at'
    t.string 'status'
    t.decimal 'total_amount'
    t.datetime 'created_at', null: false
    t.datetime 'updated_at', null: false
    t.index ['user_id'], name: 'index_bookings_on_user_id'
    t.index ['venue_id'], name: 'index_bookings_on_venue_id'
  end

  create_table 'payments', force: :cascade do |t|
    t.integer 'booking_id', null: false
    t.string 'provider'
    t.string 'provider_transaction_id'
    t.decimal 'amount'
    t.string 'status'
    t.json 'payload'
    t.datetime 'created_at', null: false
    t.datetime 'updated_at', null: false
    t.index ['booking_id'], name: 'index_payments_on_booking_id'
  end

  create_table 'reviews', force: :cascade do |t|
    t.integer 'user_id', null: false
    t.integer 'venue_id', null: false
    t.integer 'rating'
    t.text 'comment'
    t.datetime 'created_at', null: false
    t.datetime 'updated_at', null: false
    t.index ['user_id'], name: 'index_reviews_on_user_id'
    t.index ['venue_id'], name: 'index_reviews_on_venue_id'
  end

  create_table 'users', force: :cascade do |t|
    t.string 'email', default: '', null: false
    t.string 'encrypted_password', default: '', null: false
    t.string 'reset_password_token'
    t.datetime 'reset_password_sent_at'
    t.datetime 'remember_created_at'
    t.datetime 'created_at', null: false
    t.datetime 'updated_at', null: false
    t.string 'role', default: 'user', null: false
    t.index ['email'], name: 'index_users_on_email', unique: true
    t.index ['reset_password_token'], name: 'index_users_on_reset_password_token', unique: true
  end

  create_table 'venues', force: :cascade do |t|
    t.integer 'owner_id', null: false
    t.string 'title'
    t.text 'description'
    t.string 'sport_type'
    t.decimal 'price_per_hour'
    t.integer 'capacity'
    t.string 'address'
    t.boolean 'active'
    t.datetime 'created_at', null: false
    t.datetime 'updated_at', null: false
    t.index ['owner_id'], name: 'index_venues_on_owner_id'
  end

  add_foreign_key 'active_storage_attachments', 'active_storage_blobs', column: 'blob_id'
  add_foreign_key 'active_storage_variant_records', 'active_storage_blobs', column: 'blob_id'
  add_foreign_key 'availabilities', 'venues'
  add_foreign_key 'bookings', 'users'
  add_foreign_key 'bookings', 'venues'
  add_foreign_key 'payments', 'bookings'
  add_foreign_key 'reviews', 'users'
  add_foreign_key 'reviews', 'venues'
  add_foreign_key 'venues', 'owners'
end
