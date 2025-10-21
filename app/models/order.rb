class Order < ApplicationRecord
  belongs_to :customer
  
  # Bir siparişin birden çok kalemi (OrderItem) vardır
  has_many :order_items, dependent: :destroy
  
  # Siparişte hangi menü öğelerinin olduğunu görmek için (N:M ilişki)
  has_many :menu_items, through: :order_items

  # Siparişin birden çok şef tarafından hazırlanabilir (N:M ilişki)
  has_and_belongs_to_many :chefs
end