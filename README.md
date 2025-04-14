# README


# When first opening the repository run the following commands:

* Dowload Gemfile -> bundle install
* Bootstrap styling -> rails assets:precompile
* Activate Dummy acounts -> bin/rails db:fixtures:load
* Submit generate changes -> bin/rails db:migrate
* To run server -> rails s or bin/rails server

😠
😺

# Manually verify account
* bin/rails console
* User.all (optional)
* user = User.find(980190962)   the #980190962 is just the account id
* user.update(verified: true, verification_token: nil)

* To log in use
* Email: one@example.com
* Password: password 


This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

* Ruby version

* System dependencies

* Configuration

* Database creation

* Database initialization

* How to run the test suite

* Services (job queues, cache servers, search engines, etc.)

* Deployment instructions

* ...
