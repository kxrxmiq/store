module Operations
  module Subscriber
    class Update < Base
      step Contract::Build(constant: Forms::Subscriber::Update)
      step Contract::Validate()
      step Contract::Persist()

      left :handle_errors
    end
  end
end
