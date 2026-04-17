FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

# Required tools install
RUN apt-get update && \
    apt-get install -y apache2 wget unzip && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

# Default files remove
RUN rm -rf /var/www/html/*

# Download ZIP from GitHub
RUN wget https://github.com/nawab8997/harsh/archive/refs/heads/main.zip

# Unzip file
RUN unzip main.zip

# Move files to web directory
RUN cp -r harsh-main/* /var/www/html/

# Clean extra files
RUN rm -rf harsh-main main.zip

EXPOSE 80

CMD ["apachectl", "-D", "FOREGROUND"]
