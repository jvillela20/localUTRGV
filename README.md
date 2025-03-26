# README

When first opening the repository run the following commands:

* Dowload Gemfile -> bundle install
* Bootstrap styling -> rails assets:precompile
* To run server -> rails s or bin/rails server
* Activate Dummy acounts -> bin/rails db:fixtures:load
* Authentication -> bin/rails generate migration AddUniqueConstraintToUsersEmail
* Submit generate changes -> bin/rails db:migrate

😠
😺

maybe yes maybe not - bin/rails generate migration RenameEmailAddressToEmail
then - bin/rails db:migrate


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
