class Subscriber < ApplicationRecord
  belongs_to :product
  generates_token_for :unsubscribe
  
  before_validation :normalize_email
  
  validates :email, presence: true,
                    format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :email, uniqueness: { scope: :product_id, case_sensitive: false }

  private

  def normalize_email
    self.email = email.to_s.strip.downcase
  end
end
