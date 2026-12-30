# Removes the sessions and tokens of the setup, and the "pycharm" token that the
# token-generated shot creates. Only the seeded tokens are left.
users = User.where(id: [5, 6])
UserSession.where(user: users).delete_all
ApiToken.where(user: users).where.not("description LIKE 'Seeded token%'").destroy_all
Rails.cache.clear
puts "sessions and non-seeded API tokens of users 5 and 6 removed"
