class Notification < ApplicationRecord
    belongs_to :user
    belongs_to :notifiable, polymorphic: true

    scope :read, -> { where.not(read_at: nil) }
    scope :unread, -> { where(read_at: nil) }

    before_create :mark_notified_at_time
    after_commit :cleanup_old_notifications, on: :create

    scope :for_conversations, -> { where(notifiable_type: "Conversation") }
    scope :for_broadcasts, -> { where(notifiable_type: "Broadcast") }

    scope :for_user, ->(user_id) { where(user_id: user_id) }


    class << self
        def schedule_cleanup_for(user_id)
            Notifications::CleanupUserJob.perform_async(user_id)
        end
    end

    private

    def mark_notified_at_time
        self.notified_at = Time.current
    end

    def cleanup_old_notifications
        self.class.schedule_cleanup_for(user_id)
    end
end
