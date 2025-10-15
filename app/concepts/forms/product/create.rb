module Forms
  module Product
    class Create < Base
      validation do
        params do
          required(:name).filled(:string)
          required(:inventory_count).filled(:integer, gteq?:0)
          optional(:description).maybe(:string)
          optional(:featured_image)
        end

        rule(:inventory_count) do 
          if value.is_a?(String)
            key.failure("must be a number") unless value.match?(/\A\d+\z/)
          end
        end
      end
    end
  end
end
