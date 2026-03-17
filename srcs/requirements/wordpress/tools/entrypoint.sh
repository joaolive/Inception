#!/bin/bash

ALREADY_EXISTS='false'
DATADIR='/wp'

check_env() {
	i=0
	while read var; do
		content=$(eval "echo \${$var}")
		if [ -z "$content" ]; then
			echo "You need to specify $var"
			i=$((i+1))
		fi
	done << EOF
DOMAIN_NAME
WP_SITE_TITLE
WP_ADMIN_USER
WP_ADMIN_PASSWORD
WP_ADMIN_EMAIL
WP_USER
WP_PASSWORD
WP_EMAIL
DB_USER
DB_PASSWORD
DB_NAME
EOF

	if [ $i -gt 0 ]; then
		exit 1
	fi
}

wait_db() {
	i=0
	while ! mysqladmin ping -hmariadb --silent; do
		sleep 2
		i=$((i+1))
		if [ $i -gt 60 ]; then
			echo "Can't connect to database after 2mins."
			exit 1
		fi
	done
}

main() {
	if [ -f "$DATADIR/wp-config.php" ]; then
		ALREADY_EXISTS='true'
	fi

	if [ "$ALREADY_EXISTS" = 'false' ]; then
		check_env
		echo "Waiting for database..."
		wait_db
		echo "Database is ready."
		echo "Installing Wordpress..."

		wget -q -O - https://wordpress.org/latest.tar.gz | tar -xz -C /wp --strip-components=1
		#chmod -R +rwx /wp

		wp --allow-root --path=$DATADIR config create --dbname="$DB_NAME" --dbuser="$DB_USER" --dbpass="$DB_PASSWORD" --dbhost="mariadb":"3306" --dbprefix='wp_'
		wp --allow-root --path=$DATADIR core install --url="$DOMAIN_NAME" --title="$WP_SITE_TITLE" --admin_user="$WP_ADMIN_USER" --admin_password="$WP_ADMIN_PASSWORD" --admin_email="$WP_ADMIN_EMAIL"
		wp --allow-root --path=$DATADIR user create "$WP_USER" "$WP_EMAIL" --role='editor' --user_pass="$WP_PASSWORD"

		echo -e "\nWordpress installation done. Ready for start up.\n"
	else
		echo "Wordpress is already installed"
	fi

	chmod -R 777 $DATADIR
	echo "Starting PHP-FPM..."
	exec "$@"
}

if [ "$1" = 'php-fpm' ]; then
	main $@
else
	exec "$@"
fi
