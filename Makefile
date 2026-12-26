all:
	sudo mkdir -p /home/wschafer/data/{mariadb,wordpress}
	docker compose -f srcs/docker-compose.yml up --build -d

