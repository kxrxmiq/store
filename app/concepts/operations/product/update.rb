module Operations
  module Product
    class Update < Base
      step Model(::Product, :find)
      step Contract::Build(constant: Forms::Product::Update)
      step Contract::Validate()
      step Contract::Persist()

      left :handle_errors
    end
  end
end
