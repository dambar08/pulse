class Session < ApplicationRecord
  belongs_to :user

  scope :active, -> { where("expires_at > ?", Time.current) }

  def self.digest(token)
    Digest::SHA256.hexdigest(token)
  end

  def self.issue_for(user, expires_in: 30.days)
    token = SecureRandom.urlsafe_base64(32)

    session = user.sessions.create!(
      token_digest: digest(token),
      expires_at: expires_in.from_now
    )

    [ session, token ]
  end
end
