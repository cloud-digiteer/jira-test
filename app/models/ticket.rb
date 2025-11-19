class Ticket < ApplicationRecord
  belongs_to :project
  belongs_to :reporter, class_name: 'User'
  belongs_to :assigned_to, class_name: 'User', optional: true
  has_many :comments, dependent: :destroy
  has_many :activity_logs, dependent: :destroy

  validates :title, presence: true
  validates :status, presence: true
  validates :priority, presence: true

  enum status: { open: 0, in_progress: 1, blocked: 2, resolved: 3 }
  enum priority: { low: 0, medium: 1, high: 2 }

  # Scopes
  scope :by_status, ->(status) { where(status: status) }
  scope :by_priority, ->(priority) { where(priority: priority) }
  scope :by_assignee, ->(user_id) { where(assigned_to_id: user_id) }
  scope :by_project, ->(project_id) { where(project_id: project_id) }
  
  # Methods for transitioning states or other business logic can be added here

  def transition_to!(new_status)
    if Ticket.statuses.keys.include?(new_status)
      with_transaction_returning_status do
        update!(status: new_status)
        activity_logs.create!(action: 'status_changed', details: { new_status: new_status })
      end
    end
  end

  def assign_to!(user)
    if user
      with_transaction_returning_status do
        update!(assigned_to: user)
        activity_logs.create!(action: 'assigned', details: { new_assignee_id: user.id })
      end
    end
  end
end