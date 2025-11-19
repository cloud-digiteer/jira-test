class Comment < ApplicationRecord
  belongs_to :ticket
  belongs_to :user

  validates :content, presence: true

  # Scopes
  default_scope { order(created_at: :asc) }
end