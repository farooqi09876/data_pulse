class DailyMetricResource
  include Alba::Resource

  attributes :date, :impressions, :clicks, :ctr

  attribute :average_position do |metric|
    metric.average_position.to_f
  end
end
