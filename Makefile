name = inception

all: build up

build:
	mkdir -p /home/joaolive/data/mariadb
	mkdir -p /home/joaolive/data/wordpress
	mkdir -p /home/joaolive/data/retroassembly
	docker compose -f srcs/docker-compose.yml build

up:
	docker compose -f srcs/docker-compose.yml up -d

down:
	docker compose -f srcs/docker-compose.yml down

clean:
	docker compose -f srcs/docker-compose.yml down -v --rmi all --remove-orphans

fclean: clean
	docker system prune -af --volumes
	@docker run --rm -v /home/joaolive/data:/data debian:bookworm-slim sh -c "rm -rf /data/mariadb/* /data/wordpress/*"

re: fclean all

.PHONY: all build up down clean fclean re
