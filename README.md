docker build .

cd development/

docker-compose run web bundle install

docker-compose run web rails db:setup

docker-compose build

