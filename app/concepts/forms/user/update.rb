module Forms
  module User
    class Update < Base
      property :password_confirmation
      property :unconfirmed_email

      validation do
        params do
          optional(:first_name).maybe(:string)
          optional(:last_name).maybe(:string)
          optional(:first_name).maybe(:string)
          optional(:email_address).maybe(:string)
          optional(:email_address).maybe(format?: URI::MailTo::EMAIL_REGEXP)
          optional(:password).maybe(:string)
          optional(:email_confirmation).maybe(:true)
          optional(:password_confirmation).maybe(:true)
        end
        
        rule(:email) do
          email = email.to_s.strip.downcase
        end
      end
    end
  end
end
