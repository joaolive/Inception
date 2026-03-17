#!/bin/bash

set -e

# Garante que o usuário do banco tenha permissão de escrita no volume montado pelo Docker
chown -R mysql:mysql /var/lib/mysql

if [ ! -d "/var/lib/mysql/${DB_NAME}" ]; then
	echo "Initializing MariaDB..."

	# Cria as tabelas de sistema do MariaDB na pasta vazia do volume
	mysql_install_db --user=mysql --datadir=/var/lib/mysql > /dev/null

	# Inicia o MariaDB temporariamente em background
	mysqld_safe --datadir=/var/lib/mysql &

	for i in {30..0}; do
		if mariadb -e 'SELECT 1' &> /dev/null; then
			break
		fi
		echo "Waiting for MariaDB..."
		sleep 1
	done

	echo "Setting up WordPress database and users..."
	mariadb -e "CREATE DATABASE IF NOT EXISTS \`${DB_NAME}\`;"
	mariadb -e "CREATE USER IF NOT EXISTS \`${DB_USER}\`@'%' IDENTIFIED BY '${DB_PASSWORD}';"
	mariadb -e "GRANT ALL PRIVILEGES ON \`${DB_NAME}\`.* TO \`${DB_USER}\`@'%';"
	mariadb -e "ALTER USER 'root'@'localhost' IDENTIFIED BY '${DB_ROOT_PASSWORD}';"
	mariadb -e "FLUSH PRIVILEGES;"

	# Desliga o servidor temporário usando a nova senha de root
	mysqladmin -u root -p"${DB_ROOT_PASSWORD}" shutdown
else
	echo "MariaDB already initialized."
fi

echo "Starting MariaDB..."

# Assume o processo principal (PID 1)
exec mysqld_safe --datadir=/var/lib/mysql
