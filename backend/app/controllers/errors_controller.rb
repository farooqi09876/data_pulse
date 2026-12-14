class ErrorsController < ApplicationController
  skip_before_action :authenticate_user!

  def not_found
    render_error(:not_found, "not_found", "This endpoint does not exist.")
  end
end
