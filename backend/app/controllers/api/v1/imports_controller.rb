module Api
  module V1
    class ImportsController < ApplicationController
      def create
        website = current_user.websites.find(params[:website_id])
        render_data CsvImporter.new(website, params[:file]).call
      end
    end
  end
end
