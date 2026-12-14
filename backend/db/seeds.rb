if Rails.env.local?
  user = User.find_or_create_by!(email: "saim@datapulse.com") do |new_user|
    new_user.password = "12345678"
  end

  shop = user.websites.find_or_create_by!(url: "https://shop.example.com/") do |website|
    website.name = "Example Shop"
    website.description = "Sample site with 60 days of data and a few unreported days"
  end

  user.websites.find_or_create_by!(url: "https://blog.example.com/") do |website|
    website.name = "Example Blog"
    website.description = "Sample site with no data yet"
  end

  random = Random.new(42)
  first_day = 60.days.ago.to_date
  unreported_days = [ 12, 13, 31, 47 ]

  metrics = (0...60).excluding(*unreported_days).map do |day|
    impressions = 900 + (day * 14) + random.rand(0..350)

    {
      date: first_day + day,
      impressions: impressions,
      clicks: (impressions * random.rand(0.04..0.075)).round,
      average_position: (9.5 - (day * 0.06) + random.rand(-0.5..0.5)).round(1)
    }
  end

  shop.daily_metrics.insert_all(metrics, unique_by: %i[website_id date]) if shop.daily_metrics.none?
end
