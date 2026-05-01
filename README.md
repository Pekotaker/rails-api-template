# Rails API Template

A Rails API-only starter template with:

- Rails API mode
- PostgreSQL
- RSpec
- FactoryBot
- Faker
- Devise JWT
- Pundit
- Sidekiq
- Kaminari
- RuboCop
- Brakeman
- Slim
- Pry / Byebug
- Docker Compose for PostgreSQL and Redis

## Setup

```bash
cp .env.sample .env
docker compose up -d
bundle install
bin/rails db:create db:migrate
bin/rails server
```

In another terminal:

```bash
bundle exec sidekiq
```

## Test

```bash
bundle exec rspec

bundle exec rubocop

bundle exec brakeman
```
