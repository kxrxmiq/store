module Operations
  module Session
    class Update < Base
      step Contract::Build(constant: Forms::Session::Update)
      step Contract::Validate()
      step Contract::Persist()

      left :handle_errors
    end
  end
end
