all:
	mkdir -p /home/wschafer/data/mariadb
	docker compose -f srcs/docker-compose.yml up --build -d



# Delete your Compose containers and their declared volumes
# docker compose -f srcs/docker-compose.yml down -v