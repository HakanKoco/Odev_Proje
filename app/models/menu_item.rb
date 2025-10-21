class MenuItem < ApplicationRecord
    has_many :order_items, dependent: :destroy
    # Bu menü öğesinin hangi siparişlerde olduğunu görmek için
    has_many :orders, through: :order_items
  end