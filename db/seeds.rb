if Rails.env.development?
  admin = User.find_or_initialize_by(username: 'admin')
  admin.assign_attributes(
    email: 'admin@example.test',
    password: 'password',
    password_confirmation: 'password',
    confirmed_at: Time.current,
    admin: true,
    contributor: true,
    curator: true,
    editor: true,
    given: 'Admin',
    family: 'User'
  )
  admin.save!

  puts 'Seeded admin user: admin@example.test / password'
else
  puts "Skipping development seeds in #{Rails.env}"
end
