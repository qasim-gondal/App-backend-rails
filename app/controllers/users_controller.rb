class UsersController < ApplicationController
    before_action :authenticate_user!, only: [ :show, :update ]

    # POST /signup
    def create
      user = User.new(user_params)
      if user.save
        render json: { message: "User created successfully", user: user }, status: :created
      else
        render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
      end
    end

    # GET /profile
    def show
      render json: current_user
    end

    # PUT /profile
    def update
      if current_user.update(user_params)
        render json: { message: "Profile updated successfully", user: current_user }
      else
        render json: { errors: current_user.errors.full_messages }, status: :unprocessable_entity
      end
    end

    private

    def user_params
      params.require(:user).permit(:name, :email, :password, :password_confirmation)
    end
end
