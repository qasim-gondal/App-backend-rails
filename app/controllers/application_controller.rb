class ApplicationController < ActionController::API
  def current_user
    token = request.headers["Authorization"]&.split(" ")&.last
    return nil if token.nil?

    decoded_token = JWT.decode(token, Rails.application.secret_key_base, true, { algorithm: "HS256" })
    user_id = decoded_token[0]["user_id"]
    @current_user = User.find_by(id: user_id)

  rescue JWT::DecodeError
    nil
  end

  def authenticate_user!
    token = request.headers["Authorization"].split(" ").last
    decoded = JWT.decode(token, Rails.application.secret_key_base, true, algorithm: "HS256").first
    user = User.find(decoded["user_id"])

    if user.token_version != decoded["token_version"]
      render json: { error: "Invalid token" }, status: :unauthorized
    else
      @current_user = user
    end
  rescue JWT::DecodeError
    render json: { error: "Invalid token" }, status: :unauthorized
  end
end
