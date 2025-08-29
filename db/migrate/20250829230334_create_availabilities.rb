# frozen_string_literal: true

class CreateAvailabilities < ActiveRecord::Migration[7.0]
  def change
    create_table :availabilities do |t|
      t.references :venue, null: false, foreign_key: true
      t.datetime :starts_at
      t.datetime :ends_at
      t.boolean :bookable

      t.timestamps
    end
  end
end
