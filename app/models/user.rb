class User < ApplicationRecord
    has_secure_password

    validates :name, presence: true
    validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
    validates :passcode, length: { is: 4 }, allow_nil: true
    has_many :tasks, dependent: :destroy

    def invalidate_token
        self.token_version = (self.token_version || 0) + 1
        save!
      end
end
