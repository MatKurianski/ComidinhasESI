# Categories the product form requires (a product needs at least one),
# plus a local seller so `bin/rails db:seed` can be followed by a login.
# Local login: vendedor / vendedor

%w[Doce Salgado Massa Bebida].each do |name|
  Category.find_or_create_by!(name: name)
end

User.find_or_create_by!(username: "vendedor") do |user|
  user.email = "vendedor@localhost"
  user.password = "vendedor"
  user.password_confirmation = "vendedor"
end
