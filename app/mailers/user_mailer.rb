class UserMailer < ApplicationMailer
  def verification_email
    @user = params[:user]
    @url = verify_user_url(@user.verification_token)
    mail(to: @user.email_address, subject: 'Verify your email address')
  end
end