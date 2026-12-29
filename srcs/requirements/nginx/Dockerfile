FROM debian:boolworm

RUN apt-get update && \
    apt-get install -y nginx openssl && \
    rm -rf /var/lib/apt/lists/*
    
COPY conf/50-server.cnf /etc/mysql/mariadb.conf.d/50-server.cnf

#Generate or configure an SSL certificate.


EXPOSE 443

ENTRYPOINT ["nginx", "-g", "daemon off;"]