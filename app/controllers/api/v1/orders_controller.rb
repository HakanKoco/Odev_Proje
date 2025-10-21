class Api::V1::OrdersController < ApplicationController
    # GET /api/v1/orders
    def index
      # Müşteri ve şefleri önyükle
      @orders = Order.all.includes(:customer, :chefs) 
      render json: @orders, include: [:customer, :chefs]
    end
  
    # GET /api/v1/orders/:id
    def show
      @order = Order.find(params[:id])
      # Müşteri, şefler ve sipariş kalemlerini (içindeki menü öğesiyle birlikte) dahil et
      render json: @order, include: [
        :customer, 
        :chefs, 
        order_items: { 
          include: [:menu_item] 
        }
      ]
    rescue ActiveRecord::RecordNotFound
      render json: { error: "Sipariş bulunamadı" }, status: :not_found
    end
  end