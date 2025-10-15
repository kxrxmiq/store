module Operations
  module Product
    class Create < Base
      step Model(::Product, :new)
      step Contract::Build(constant: Forms::Product::Create)
      step Contract::Validate()
      step Contract::Persist()

      left :handle_errors
    end
  end
end
