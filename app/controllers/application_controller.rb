class ApplicationController < ActionController::API
  attr_reader :current_user

  private

  def authenticate_request
    token = request.headers["Authorization"]&.split(" ")&.last

    unless token
      return render json: { error: "Missing token" }, status: :unauthorized
    end

    if JwtDenylist.exists?(token: token)
      return render json: { error: "Invalid token" }, status: :unauthorized
    end

    decoded_token = JsonWebTokenService.decode(token)
    unless decoded_token && decoded_token["user_id"]
      return render json: { error: "Invalid token" }, status: :unauthorized
    end

    @current_user = User.find_by(id: decoded_token["user_id"])
    unless @current_user
      render json: { error: "Invalid token: User not found" }, status: :unauthorized
    end
  end
end
