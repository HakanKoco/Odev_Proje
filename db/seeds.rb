# db/seeds.rb

# Temizlik
OrderItem.destroy_all
Order.destroy_all
Customer.destroy_all
MenuItem.destroy_all
Chef.destroy_all

puts "Veri tabanı temizlendi."

# 1. Müşteriler
customer1 = Customer.create!(name: "Mehmet Yılmaz", phone: "555-1234")
customer2 = Customer.create!(name: "Elif Demir", phone: "555-5678")

# 2. Şefler
chef1 = Chef.create!(name: "Ahmet Usta", specialization: "Ana Yemekler")
chef2 = Chef.create!(name: "Buse Hanım", specialization: "Tatlılar")

# 3. Menü Öğeleri
item1 = MenuItem.create!(name: "Izgara Somon", price: 120.00, category: "Ana Yemek")
item2 = MenuItem.create!(name: "Mercimek Çorbası", price: 30.00, category: "Çorba")
item3 = MenuItem.create!(name: "Sufle", price: 55.00, category: "Tatlı")

# 4. Siparişler
order1 = customer1.orders.create!(status: "Hazırlanıyor", total_amount: 0.0) # Tutar OrderItem'larla güncellenecek
order2 = customer2.orders.create!(status: "Teslim Edildi", total_amount: 0.0)

# 5. Sipariş Kalemleri (OrderItem)
order1.order_items.create!(menu_item: item1, quantity: 1)
order1.order_items.create!(menu_item: item2, quantity: 2)

order2.order_items.create!(menu_item: item3, quantity: 1)

# 6. Order (Toplam Tutar Hesaplama - Geliştirilmiş Seed)
order1.update!(total_amount: (1 * item1.price) + (2 * item2.price)) # 120 + 60 = 180
order2.update!(total_amount: (1 * item3.price)) # 55

# 7. Şef-Sipariş İlişkisi (N:M)
order1.chefs << [chef1] # Ana yemek siparişini Ahmet Usta hazırlıyor
order2.chefs << [chef2] # Tatlı siparişini Buse Hanım hazırlıyor

puts "Test verileri başarıyla oluşturuldu."