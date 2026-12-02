# syntax=docker/dockerfile:1
FROM ruby:3.3 AS builder
WORKDIR /site
ENV JEKYLL_ENV=production
COPY Gemfile Gemfile.lock* ./
RUN bundle install
COPY . .
RUN bundle exec rake lint
RUN bundle exec jekyll build
RUN bundle exec rake htmlproofer

FROM nginx:1.27-alpine
COPY nginx/nginx.conf /etc/nginx/nginx.conf
COPY --from=builder /site/_site/ /usr/share/nginx/html/
