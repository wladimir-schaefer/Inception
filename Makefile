all:
	mkdir -p /home/wschafer/data/mariadb /home/wschafer/data/wordpress
	docker compose -f srcs/docker-compose.yml up --build -d



# Delete your Compose containers and their declared volumes
# docker compose -f srcs/docker-compose.yml down -v