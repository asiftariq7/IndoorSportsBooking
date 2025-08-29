# frozen_string_literal: true

class CreateVenues < ActiveRecord::Migration[7.0]
  def change
    create_table :venues do |t|
      t.references :owner, null: false, foreign_key: true
      t.string :title
      t.text :description
      t.string :sport_type
      t.decimal :price_per_hour
      t.integer :capacity
      t.string :address
      t.boolean :active

      t.timestamps
    end
  end
end
