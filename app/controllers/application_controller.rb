class ApplicationController < ActionController::Base
    helper_method :logged_in?, :current_user

    def current_user
      return unless session[:user_id]

      @user = User.find_by(id: session[:user_id])
      session[:user_id] = nil if @user.nil?
      @user
    end
  
    def logged_in?
      !!current_user
    end
  
    def authorized
      redirect_to '/login/index' unless logged_in?
    end

    def require_permission
      product = Product.find_by(id: params[:id])
      if product.nil? || current_user.nil? || current_user != product.user
        redirect_to root_path
      end
    end
end
