class Chef < ApplicationRecord
    # Bir şef birden çok siparişte çalışabilir (N:M ilişki)
    has_and_belongs_to_many :orders
  end