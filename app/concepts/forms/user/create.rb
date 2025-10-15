module Forms
  module User
    class Create < Base
      property :password_confirmation
      property :unconfirmed_email

      validation do
        params do
          required(:first_name).filled(:string)
          required(:last_name).filled(:string)
          required(:first_name).filled(:string)
          required(:email_address).filled(:string)
          required(:email_address).filled(format?: URI::MailTo::EMAIL_REGEXP)
          required(:password).filled(:string)
          required(:unconfirmed_email).filled(:true)
          required(:password_confirmation).filled(:true)
        end

        rule(:email) do
          email = email.to_s.strip.downcase
        end
      end
    end
  end
end
