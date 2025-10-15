module Operations
  module User
    class Create < Base
      step Model(User, :new)
      step Contract::Build(constant: Forms::User::Create)
      step Contract::Validate()
      step Contract::Persist()

      left :handle_errors
    end
  end
end
