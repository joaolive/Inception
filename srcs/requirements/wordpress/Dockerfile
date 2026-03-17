FROM debian:bookworm-slim

RUN apt-get update && \
	apt-get install -y \
	php8.2-fpm \
	php8.2-mysql \
	mariadb-client \
	wget \
	tar \
	ca-certificates && \
	mkdir -p /run/php /wp && \
	rm -rf /var/lib/apt/lists/*

RUN wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && \
	chmod +x wp-cli.phar && \
	mv wp-cli.phar /usr/local/bin/wp

COPY conf/www.conf /etc/php/8.2/fpm/pool.d/www.conf

COPY --chmod=755 tools/entrypoint.sh /usr/local/bin/entrypoint.sh

RUN ln -s /usr/sbin/php-fpm8.2 /usr/local/bin/php-fpm

EXPOSE 9000

WORKDIR /wp

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]

CMD ["php-fpm", "-F"]
