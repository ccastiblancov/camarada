require 'faker'
require 'open-uri'

# Create 100 camera seeds
100.times do
  brand = Faker::Company.name
  model = Faker::Device.model_name
  user = User.order(Arel.sql('RANDOM()')).first

  camera = Camera.new(
    brand: brand,
    model: model,
    user: user
  )

  photo_url = Faker::LoremFlickr.image(size: "300x300", search_terms: ['technics'])
  photo_io = URI.open(photo_url)

  camera.photo.attach(io: photo_io, filename: "#{brand}_#{model}.jpg") if photo_io.present?

  if camera.save
    puts "Camera created: #{brand} #{model}"
  else
    puts "Failed to create camera: #{brand} #{model}"
    puts "Errors: #{camera.errors.full_messages}"
  end
end
