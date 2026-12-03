class AddOwnershipAndUniquenessConstraints < ActiveRecord::Migration[8.1]
  def change
    add_index :products, :user_id
    add_foreign_key :products, :users

    add_index :ratings, [:user_id, :product_id], unique: true
    add_index :suggestion_votes, [:user_id, :suggestion_id], unique: true
  end
end
