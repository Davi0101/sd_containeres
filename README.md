# Usando containeres

podman build -t meu_django .
podman run -p 8080:8080 meu_django

## Executando container MySQL

Para instalar o container:

- podman/docker pull mysql:8.0.45-debian

Para termos persistência do container:

- podman/docker volume create mysql_data

Para executar o container:

podman run -d \
 --name mysql8 \
 -e MYSQL_ROOT_PASSWORD='root123' \
 -e MYSQL_DATABASE='appdb' \
 -e MYSQL_USER='appuser' \
 -e MYSQL_PASSWORD='app123' \
 -p 3306:3306 \
 -v mysql_data:/var/lib/mysql \
 mysql:8.0.45-debian
