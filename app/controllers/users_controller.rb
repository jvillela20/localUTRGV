class UsersController < ApplicationController
  # Delete the line below this comment before publicly deploying it
  skip_forgery_protection only: [:create]
  skip_before_action :require_authentication, only: [:new, :create]

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    

    if @user.valid?  # Ensure validation runs
      if @user.save
        redirect_to new_session_path, notice: "Account created! Please verify your email before logging in."
      else
        render :new, status: :unprocessable_entity
      end
    else
      render :new, status: :unprocessable_entity
    end
  end
=begin

    if @user.save
      UserMailer.with(user: @user).verification_email.deliver_later
      redirect_to new_session_path, notice: "User created successfully. Please check your email to verify your account."
    else
      render :new
    end
  end


  def verify
    user = User.find_by(verification_token: params[:verification_token])
    if user
      user.verify!
      redirect_to new_session_path, notice: "Your email has been verified. Please sign in."
    else
      redirect_to new_session_path, alert: "Invalid verification token."
    end
  end

=end
  private

  def user_params
    params.require(:user).permit(:email_address, :password, :password_confirmation)
  end
end
