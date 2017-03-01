FROM ruby:2.3.3

RUN apt-get update -qq && apt-get install -y build-essential libpq-dev nodejs sqlite3

WORKDIR /media

ADD Gemfile /media/Gemfile

ADD Gemfile.lock /media/Gemfile.lock

RUN bundle install

RUN gem install rubocop --verbose

ADD . /media
