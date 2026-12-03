class HomeController < ApplicationController   

    def index
        @categories = Category.all
        @products = Product.all
    end

    def search
        @categories = Category.all
        @products = Product.where("LOWER(name) LIKE ?", "%#{params[:prodname].to_s.downcase}%")     
        render 'index'
    end

    def category
        @categories = Category.all
        category = Category.find(params[:id])
        @products = category.products

        render 'index'
    end
    
end