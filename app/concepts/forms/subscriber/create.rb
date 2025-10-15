module Forms
  module Subscriber
    class Create < BaseForm
      validation do
        params do
          required(:email).filled(:string)
          required(:email).filled(format?: URI::MailTo::EMAIL_REGEXP)
          required(:product_id).filled(:integer)
        end
        
        rule(:email) do
          email = email.to_s.strip.downcase
        end
      end
    end
  end
end

