FROM debian:bookworm

RUN apt-get update && \
    apt-get install -y nginx openssl && \
    rm -rf /var/lib/apt/lists/*
    
COPY conf/default.conf /etc/nginx/sites-available/default

RUN mkdir -p /etc/nginx/ssl && \
    openssl req -x509 -nodes -days 365 \
    -newkey rsa:2048 \
    -keyout /etc/nginx/ssl/nginx.key \
    -out /etc/nginx/ssl/nginx.crt \
    -subj "/CN=wschafer.42.fr" \
    -addext "subjectAltName=DNS:wschafer.42.fr"

EXPOSE 443

ENTRYPOINT ["nginx", "-g", "daemon off;"]