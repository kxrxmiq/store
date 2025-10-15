module Operations
  module Session
    class Create < Base
      step Model(Session, :new)
      step Contract::Build(constant: Forms::Session::Create)
      step Contract::Validate()
      step Contract::Persist()

      left :handle_errors
    end
  end
end
