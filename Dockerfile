# Start from Lambda Ruby 3.2 image
FROM public.ecr.aws/lambda/ruby:3.2

# Set working directory
WORKDIR /var/task

# Install build tools and libraries for native gems
RUN yum update -y && \
    yum install -y gcc gcc-c++ make automake autoconf libtool bzip2 bzip2-devel \
                   zlib-devel libyaml-devel readline-devel libffi-devel openssl-devel \
                   libxml2 libxml2-devel libxslt libxslt-devel && \
    yum clean all

# Install bundler
RUN gem install bundler

# Copy Gemfile and Gemfile.lock
COPY Gemfile Gemfile.lock ./

# Install gems for production environment
RUN bundle config set --local deployment true && \
    bundle config set --local without 'development test' && \
    bundle install --path vendor/bundle

# Copy the rest of the Rails app
COPY . .

# Default entrypoint (optional, can be overridden by SAM)
CMD ["lamby.handler"]