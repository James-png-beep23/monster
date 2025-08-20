# Script for populating the database. You can run it as:
#
#     mix run priv/repo/seeds.exs
#
# Inside the script, you can read and write to any of your
# repositories directly:
#
#     Lown.Repo.insert!(%Lown.SomeSchema{})
#
# We recommend using the bang functions (`insert!`, `update!`
# and so on) as they will fail if something goes wrong.
alias Lown.Repo
alias Lown.Accounts.User
alias Lown.Properties.{Apartment, Floor, Unit}
alias Lown.Rentals.Tenant

# USERS
owner = Repo.insert!(%User{name: "Alice Owner", email: "alice@rent.com", phone: "0712345678", role: ["owner"]})
caretaker = Repo.insert!(%User{name: "Bob Caretaker", email: "bob@rent.com", phone: "0723456789", role: ["caretaker"]})
tenant1 = Repo.insert!(%User{name: "Charlie Tenant", email: "charlie@rent.com", phone: "0734567890", role: ["tenant"]})
tenant2 = Repo.insert!(%User{name: "Dana Tenant", email: "dana@rent.com", phone: "0745678901", role: ["tenant"]})

# APARTMENT
apartment = Repo.insert!(%Apartment{name: "Sunset Villas", location: "Nairobi West"})

# JOIN: owner and caretaker to apartment
Repo.insert_all("users_rentals", [
  %{user_id: owner.id, apartment_id: apartment.id, inserted_at: NaiveDateTime.utc_now(), updated_at: NaiveDateTime.utc_now()},
  %{user_id: caretaker.id, apartment_id: apartment.id, inserted_at: NaiveDateTime.utc_now(), updated_at: NaiveDateTime.utc_now()}
])

# FLOORS
floor1 = Repo.insert!(%Floor{number: 1, apartment_id: apartment.id})
floor2 = Repo.insert!(%Floor{number: 2, apartment_id: apartment.id})

# UNITS
unit1 = Repo.insert!(%Unit{name: "1A", size: 80, status: "occupied", active: true, floor_id: floor1.id})
unit2 = Repo.insert!(%Unit{name: "1B", size: 75, status: "available", active: true, floor_id: floor1.id})
unit3 = Repo.insert!(%Unit{name: "2A", size: 90, status: "occupied", active: true, floor_id: floor2.id})

# JOIN: tenants to units
Repo.insert_all("users_units", [
  %{user_id: tenant1.id, unit_id: unit1.id, inserted_at: NaiveDateTime.utc_now(), updated_at: NaiveDateTime.utc_now()},
  %{user_id: tenant2.id, unit_id: unit3.id, inserted_at: NaiveDateTime.utc_now(), updated_at: NaiveDateTime.utc_now()}
])

# TENANTS
Repo.insert!(%Tenant{
  name: tenant1.name,
  email: tenant1.email,
  phone: tenant1.phone,
  start_date: ~D[2025-01-01],
  end_date: ~D[2025-12-31],
  rent_amount: Decimal.new("35000.00"),
  unit_id: unit1.id
})

Repo.insert!(%Tenant{
  name: tenant2.name,
  email: tenant2.email,
  phone: tenant2.phone,
  start_date: ~D[2025-02-01],
  end_date: ~D[2025-11-30],
  rent_amount: Decimal.new("40000.00"),
  unit_id: unit3.id
})