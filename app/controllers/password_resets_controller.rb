class PasswordResetsController < ApplicationController
def new
end
def create
    @user = User.find_by(email: params[:email])
    if @user.present?
        PasswordMailer.with(user: @user).reset.deliver_now
    end
    redirect_to root_path, notice: "If your email is registered, you will receive a password reset link shortly."
end
def edit
    @user = User.find_signed!(params[:token], purpose: "password_reset")
    rescue ActiveSupport::MessageVerifier::InvalidSignature
    redirect_to sign_in_path, alert: "Invalid or expired token"
end
def update
    @user = User.find_signed!(params[:token], purpose: "password_reset")
    if @user.update(password_params)
        redirect_to sign_in_path, notice: "Password reset successfully. Please log in."
    else
        redirect_to password_reset_path, alert: "Error resetting password"
    end
end
private
def password_params
    params.require(:user).permit(:password, :password_confirmation)
end
end