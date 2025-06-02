class MainController < ApplicationController
    def index
        # flash[:notice] = "log in sucessful"
        # flash.now[:alert] = "Invalid email or password" 
        if session[:user_id]
            @user = User.find_by(id: session[:user_id]) # find_by will not throw an error if we delete the last user / if the id soent exist.      
        end
    end
end
