FROM ruby:3.3

WORKDIR /app

# System deps
RUN apt-get update -qq && apt-get install -y \
  build-essential \
  nodejs \
  git \
  && rm -rf /var/lib/apt/lists/*

# Enable yarn via corepack
RUN corepack enable

COPY Gemfile Gemfile.lock ./
RUN bundle install

COPY . .

EXPOSE 3000

CMD ["bin/rails", "server", "-b", "0.0.0.0"]