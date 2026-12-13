# Optional eval runner image (CPU client to an OpenAI-compatible endpoint).
FROM ruby:4.0.7-bookworm

ENV DEBIAN_FRONTEND=noninteractive \
    LANG=C.UTF-8

RUN apt-get update && apt-get install -y --no-install-recommends \
      ca-certificates curl git patch build-essential \
      bubblewrap \
      python3 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /opt/friday
RUN gem install bundler -v '~> 2.5' --no-document
COPY Gemfile Gemfile.lock friday.gemspec ./
COPY lib/ lib/
COPY bin/ bin/
RUN bundle config set --local without 'development' \
    && bundle install

COPY . .

ENV FRIDAY_ROOT=/opt/friday
ENV LLM_BASE_URL=http://127.0.0.1:8080/v1
