class AddUniqueIndexToSubscribersEmail < ActiveRecord::Migration[8.0]
  def change
    add_index :subscribers, [:product_id, :email], unique: true, name: "index_subscribers_on_product_id_and_email"
  end
end



