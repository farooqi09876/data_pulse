module Api
  module V1
    class RegistrationsController < ApplicationController
      skip_before_action :authenticate_user!
      rate_limit to: 20, within: 5.minutes

      def create
        user = User.create!(registration_params)
        sign_in(user, store: false)
        render_token user, status: :created
      end

      private

      def registration_params
        params.expect(user: %i[email password password_confirmation]).with_defaults(password_confirmation: "")
      end
    end
  end
end
