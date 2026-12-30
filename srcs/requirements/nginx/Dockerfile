FROM debian:bookworm

RUN apt-get update && \
    apt-get install -y nginx openssl && \
    rm -rf /var/lib/apt/lists/*
    
COPY conf/default.conf /etc/nginx/sites-available/default

#Generate or configure an SSL certificate.


EXPOSE 443

ENTRYPOINT ["nginx", "-g", "daemon off;"]