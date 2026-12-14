module Api
  module V1
    class SessionsController < ApplicationController
      skip_before_action :authenticate_user!, only: :create
      before_action :allow_params_authentication!, only: :create
      rate_limit to: 10, within: 3.minutes, only: :create

      def create
        render_token warden.authenticate!(:database_authenticatable, scope: :user)
      end

      def destroy
        head :no_content
      end
    end
  end
end
