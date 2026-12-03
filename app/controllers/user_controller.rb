class UserController < ApplicationController
    before_action :authorized, only: [:index, :payment_method, :phone_number] # checks that the user is logged in
    before_action :authenticate, only: [:update, :updatephone]
   

    def show
        if @user = User.find_by(id:params[:id])
            @products = @user.products
            @ratings = ratings_mean(@products)
        else
            redirect_to root_path
        end 
    end

    def ratings_mean(products)
        return nil if products.none?

        average = Rating.where(product_id: products.select(:id)).average(:rate_value)
        average ? average.to_f : 0
    end

    def payment_method
        @user = User.find(session[:user_id])
    end
    
    def phone_number
        @user = User.find(session[:user_id])
    end

    def authenticate
        user = current_user
        if !user.authenticate(params[:user][:password])
            @error = "Incorrect password"
            render request.path
        end
    end    

    def update
        @user = User.find(session[:user_id])
        if @user.update(money: params[:user][:money], card: params[:user][:card], vr: params[:user][:vr], pix: params[:user][:pix])
            redirect_to "/user/"
        else 
            @user.errors.each do |error|
                puts(error.message)
            end
            redirect_to '/user/payment_method'
        end  
    end

    def updatephone
        puts('NO PHONE ACTION')
        @user = User.find(session[:user_id])
        if @user.update(phone: params[:user][:phone])
            redirect_to "/user/"
        else 
            @user.errors.each do |error|
                puts(error.message)
            end
            redirect_to '/user/phone_number'
        end  
    end

    def index
        @user = current_user
        @products = @user.products
    end

    def new 
        @user = User.new
    end
    
    def create
        
        @user = User.new(user_params)
       
        if @user.save
             redirect_to "/login/index"
        else
            render 'new'
        end
       
    end

    private
        def user_params
            params.require(:user).permit(:email, :username, :password, :avatar, :password_confirmation, :money, :card, :vr, :pix, :phone)
        end   
end