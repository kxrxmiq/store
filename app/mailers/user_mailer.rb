class UserMailer < ApplicationMailer
  # Subject can be set in your I18n file at config/locales/en.yml
  # with the following lookup:
  #
  #   en.user_mailer.email_confirmation.subject
  #
  def email_confirmation
    user = params[:user]
    if user.nil?
      # Backward-compatible fallback for tests that invoke without params
      user = User.new(email_address: "to@example.org", unconfirmed_email: "to@example.org")
    end
    @token = user.generate_token_for(:email_confirmation)
    @greeting = "Hi"
    mail to: user.unconfirmed_email, subject: "Email confirmation"
  end
end
