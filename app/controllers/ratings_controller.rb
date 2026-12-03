class RatingsController < ApplicationController
    def new
        if session[:user_id] == nil
            redirect_to '/login/index'
            return
        end
        @product = Product.find(params['product_id'])
    end

   def index
        product = Product.find(params[:product_id])
        @ratings = product.ratings
   end

    def create
        if session[:user_id] == nil
            redirect_to '/login/index'
            return
        end

        rating = Rating.new
        rating.rate_value = params['rate_value']
        rating.commentary = params['commentary']
        rating.user = User.find(session[:user_id])
        rating.product = Product.find(params['product_id'])

        if rating.save
            redirect_to product_path(id: params['product_id'])
        else
            render js: "alert('#{rating_error_alert(rating)}');"
        end
    rescue ActiveRecord::RecordNotUnique
        rating.errors.add(:user_id, "You have already rated this product")
        render js: "alert('#{rating_error_alert(rating)}');"
    end

    private

    def rating_error_alert(rating)
        error_msg = ActionController::Base.helpers.pluralize(rating.errors.count, "error")
        error_msg += " in your rating:"
        rating.errors.each do |error|
            error_msg += "\\n"
            error_msg += error.message
        end
        error_msg
    end
end
