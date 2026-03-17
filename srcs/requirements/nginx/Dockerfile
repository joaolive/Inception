FROM debian:bookworm-slim

RUN apt-get update && \
	apt-get install -y nginx openssl && \
	rm -rf /var/lib/apt/lists/* && \
	mkdir -p /certs

COPY conf/nginx.conf /etc/nginx/nginx.conf

COPY --chmod=755 tools/entrypoint.sh /usr/local/bin/entrypoint.sh

EXPOSE 443

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]

CMD ["nginx"]
