module Forms
  module User
    class Base < BaseForm
      property :password
      property :email_address
      property :first_name
      property :last_name
    end
  end
end
