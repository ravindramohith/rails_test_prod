class Order < ApplicationRecord
  belongs_to :customer
  has_and_belongs_to_many :books, join_table: "books_orders"

  scope :created_before, ->(time) { where(created_at: ...time) }

  enum :status, [ :shipped, :being_packed, :completed, :cancelled ]
end
