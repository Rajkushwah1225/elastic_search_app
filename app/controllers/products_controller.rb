class ProductsController < ApplicationController
  def index
    if params[:query].present?
      @products = Product.search(params[:query]).records.to_a
    else
      @products = Product.all
    end
  end
end
