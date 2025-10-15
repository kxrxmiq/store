module Operations
  module User
    class Update < Base
      step Contract::Build(constant: Forms::User::Update)
      step Contract::Validate()
      step Contract::Persist()

      left :handle_errors
    end
  end
end
