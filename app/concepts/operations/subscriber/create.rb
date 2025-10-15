module Operations
  module Subscriber
    class Create < Base
      step Model(Subscriber, :new)
      step Contract::Build(constant: Forms::Subscriber::Create)
      step Contract::Validate()
      step Contract::Persist()

      left :handle_errors
    end
  end
end
