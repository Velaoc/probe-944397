# frozen_string_literal: true

# A single guestbook entry: a short name and the message body, stamped with
# the time it was posted. The wall shows them newest first.
class Message < ApplicationRecord
  validates :name, presence: true, length: { maximum: 60 }
  validates :body, presence: true, length: { maximum: 500 }

  scope :newest_first, -> { order(created_at: :desc, id: :desc) }
end
