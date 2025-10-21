class CreateJoinTableChefOrder < ActiveRecord::Migration[8.0]
  def change
    create_join_table :chefs, :orders do |t|
      # t.index [:chef_id, :order_id]
      # t.index [:order_id, :chef_id]
    end
  end
end
