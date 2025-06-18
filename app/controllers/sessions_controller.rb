class SessionsController < ApplicationController
    before_action :authenticate_user!, only: [ :destroy ]

    # POST /login
    def create
      user = User.find_by(email: params[:email])
      if user&.authenticate(params[:password])
        token = generate_token(user)
        render json: { token: token, user: user }
      else
        render json: { error: "Invalid email or password" }, status: :unauthorized
      end
    end

    # POST /logout
    def destroy
      current_user.invalidate_token
      render json: { message: "Logged out successfully" }
    end

    private
    def generate_token(user)
      payload = {
        user_id: user.id,
        token_version: user.token_version || 0
      }
      JWT.encode(payload, Rails.application.secret_key_base, "HS256")
    end
end
