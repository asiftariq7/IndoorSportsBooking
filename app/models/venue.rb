# frozen_string_literal: true

class Venue < ApplicationRecord
  belongs_to :owner, class_name: 'User'
  has_many :availabilities
  has_many :bookings
  has_many :reviews
  has_many_attached :images
end
