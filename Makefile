all: vol
	@docker compose -f ./srcs/docker-compose.yml up -d --build

host:
	@grep -q 'jocorrea.42.fr' /etc/hosts || echo '127.0.0.1 jocorrea.42.fr' | sudo tee -a /etc/hosts > /dev/null

down:
	@docker compose -f ./srcs/docker-compose.yml down

re: down all

vol:
	mkdir -p "$(HOME)/data/mysql"
	mkdir -p "$(HOME)/data/wordpress"
	chmod 755 "$(HOME)/data" "$(HOME)/data/mysql" "$(HOME)/data/wordpress"

status:
	@docker compose -f ./srcs/docker-compose.yml ps -a

# Solo recursos de este proyecto compose (contenedores, red, volumenes e
# imagenes construidas por el); nunca todo Docker del host.
clean:
	@docker compose -f ./srcs/docker-compose.yml down -v --rmi local --remove-orphans

fclean: clean
	rm -rf "$(HOME)/data/mysql" "$(HOME)/data/wordpress"

.PHONY: all re down clean fclean vol host status
