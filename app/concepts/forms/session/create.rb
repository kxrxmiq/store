module Forms
    module Session
        class Create < Base       
            validation do
                required(:user_id).filled(:integer)
                optional(:ip_address).maybe(:string, max_size?: 45)
                optional(:user_agent).maybe(:string)
            end
            
            rule(user_exists: [:user_id]) do 
                unless User.exists?(id: user_id)
                key.failure("user does not exist")
            end
        end
    end
end
