Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      # Siparişleri ve sipariş detaylarını gösterir
      resources :orders, only: [:index, :show]
      # İsteğe bağlı olarak menü öğeleri eklenebilir
      # resources :menu_items, only: [:index]
    end
  end
end