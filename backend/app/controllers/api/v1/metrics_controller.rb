module Api
  module V1
    class MetricsController < ApplicationController
      include DateFiltering

      def index
        website = current_user.websites.find(params[:website_id])
        metrics = metrics_in_range(website).order(date: :desc)
        pagy, records = pagy(:offset, metrics, limit: 10, client_limit: 100)

        render_data DailyMetricResource.new(records).to_h, meta: pagy.data_hash(data_keys: %i[page limit count pages])
      end
    end
  end
end
