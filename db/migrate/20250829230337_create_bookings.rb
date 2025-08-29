# frozen_string_literal: true

class CreateBookings < ActiveRecord::Migration[7.0]
  def change
    create_table :bookings do |t|
      t.references :user, null: false, foreign_key: true
      t.references :venue, null: false, foreign_key: true
      t.datetime :starts_at
      t.datetime :ends_at
      t.string :status
      t.decimal :total_amount

      t.timestamps
    end
  end
end
