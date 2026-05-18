Attendance.destroy_all
Event.destroy_all
User.destroy_all

5.times do

  user = User.create!(
    email: Faker::Internet.email,
    encrypted_password: "password",
    first_name: Faker::Name.first_name,
    last_name: Faker::Name.last_name,
    description: Faker::Lorem.paragraph
  )

  event = Event.create!(
    start_date: Time.now + 10.days,
    duration: 60,
    title: Faker::Lorem.sentence(word_count: 3),
    description: Faker::Lorem.paragraph(sentence_count: 5),
    price: rand(1..100),
    location: Faker::Address.city,
    admin: user
  )

  Attendance.create!(
    stripe_customer_id: SecureRandom.hex(10),
    user: user,
    event: event
  )

end