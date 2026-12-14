module Api
  module V1
    class WebsitesController < ApplicationController
      before_action :set_website, only: %i[show update destroy]

      def index
        websites = current_user.websites.order(:name, :id)
        render_data WebsiteResource.new(websites).to_h
      end

      def show
        render_data WebsiteResource.new(@website).to_h
      end

      def create
        website = current_user.websites.create!(website_params)
        render_data WebsiteResource.new(website).to_h, status: :created
      end

      def update
        @website.update!(website_params)
        render_data WebsiteResource.new(@website).to_h
      end

      def destroy
        @website.destroy!
        head :no_content
      end

      private

      def set_website
        @website = current_user.websites.find(params[:id])
      end

      def website_params
        params.expect(website: %i[name url description])
      end
    end
  end
end
