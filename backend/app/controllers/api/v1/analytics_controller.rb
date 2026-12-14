module Api
  module V1
    class AnalyticsController < ApplicationController
      include DateFiltering

      def show
        website = current_user.websites.find(params[:website_id])
        render_data AnalyticsReport.new(metrics_in_range(website)).call
      end
    end
  end
end
