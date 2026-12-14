class ApplicationController < ActionController::API
  include ErrorHandling
  include Pagy::Method

  before_action :authenticate_user!

  private

  def render_data(data, status: :ok, **extra)
    render json: { data: data, **extra }, status: status
  end

  def render_token(user, status: :ok)
    token = request.env["warden-jwt_auth.token"]
    render_data({ token: token, user: UserResource.new(user).to_h }, status: status)
  end
end
