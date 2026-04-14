salon = Salon.create!(
  name:         'Glamour Salon & Spa',
  description:  'Premium salon offering haircuts, colouring, massages and more.',
  address:      '123 Main Street',
  city:         'New York',
  state:        'NY',
  zip_code:     '10001',
  phone:        '+1-555-100-2000',
  email:        'info@glamoursalon.com',
  opening_time: '09:00',
  closing_time: '20:00',
  owner_id:     2,   # corresponds to salon_owner seed in user_service
  active:       true
)

[
  { name: 'Classic Haircut',    category: 'haircut',   duration_minutes: 30,  price: 35.00 },
  { name: 'Balayage Colouring', category: 'coloring',  duration_minutes: 120, price: 150.00 },
  { name: 'Blow Dry & Style',   category: 'styling',   duration_minutes: 45,  price: 50.00 },
  { name: 'Deep Conditioning',  category: 'treatment', duration_minutes: 60,  price: 70.00 },
  { name: 'Manicure',           category: 'nails',     duration_minutes: 45,  price: 40.00 },
  { name: 'Pedicure',           category: 'nails',     duration_minutes: 60,  price: 55.00 }
].each { |attrs| salon.services.create!(attrs) }

salon.staff_members.create!(
  user_id:         3,   # corresponds to staff seed in user_service
  specialization:  'Hair Colourist',
  bio:             'Expert in balayage and highlights with 8 years of experience.',
  experience_years: 8,
  active:          true
)

puts "Seeded #{Salon.count} salons, #{Service.count} services, #{StaffMember.count} staff members"
