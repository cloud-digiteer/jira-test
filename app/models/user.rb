class User < ApplicationRecord
  # Assume Devise or similar auth system is in use
  has_many :tickets_as_reporter, class_name: 'Ticket', foreign_key: 'reporter_id', dependent: :destroy
  has_many :assigned_tickets, class_name: 'Ticket', foreign_key: 'assigned_to_id', dependent: :destroy
  has_many :comments, dependent: :destroy

  enum role: { admin: 0, agent: 1, requester: 2 }

  # Scope and methods for user-specific logic
end