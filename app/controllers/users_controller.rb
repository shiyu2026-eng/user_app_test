class UsersController < ApplicationController
    allow_unauthenticated_access only: %i[ new create ]

    def new
        @user = User.new
    end

    def create
        @user = User.new(params.permit(:email_address, :password, :password_confirmation))

        if !@user.password_confirmation
            redirect_to signup_path, alert: "Password and confirmation do not match."
            return
        end

        if @user.save
            redirect_to new_session_path, notice: "Account created successfully. Please log in."
        else
            render :new, status: :unprocessable_entity
        end
    end
end
