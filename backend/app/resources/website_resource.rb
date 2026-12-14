class WebsiteResource
  include Alba::Resource

  attributes :id, :name, :url, :description, :created_at, :updated_at
end
