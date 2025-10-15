module Forms
  module Subscriber
    class Create < BaseForm
      validation do
        params do
          optional(:email).maybe(:string)
          optional(:email).maybe(format?: URI::MailTo::EMAIL_REGEXP)
          optional(:product_id).filled(:integer)
        end

        rule(:email) do
          email = email.to_s.strip.downcase
        end
      end
    end
  end
end
