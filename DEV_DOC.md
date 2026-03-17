# Inception Developer Documentation

## Project Architecture
The project follows a standard 3-tier web architecture entirely containerized using Docker, based on Debian Bookworm slim images:
1. **NGINX:** The reverse proxy / web server.
2. **WordPress (PHP-FPM):** The application server layer.
3. **MariaDB:** The database storage layer.

## Docker Compose Services
The application is orchestrated via `docker-compose.yml` defining three distinct services:
- **nginx**: Depends on WordPress. Maps port given locally (443:443) and shares the `wordpress_data` volume to serve static files.
- **wordpress**: Depends on MariaDB. Exposes PHP-FPM on port 9000 internally. Checks database connection on startup using `mysqladmin`.
- **mariadb**: Runs MySQL on internal port 3306. Stores databases locally.

## Dockerfiles and Containers
Each service contains its respective `Dockerfile` inside `srcs/requirements/<service>/`. 
All containers are built from scratch on top of `debian:bookworm-slim`.
Instead of directly calling infinite loop commands, each container correctly identifies its main foreground process via `CMD` (e.g., `php-fpm -F`, `nginx -g daemon off;`, `mysqld_safe`), preserving PID 1 behavior and graceful termination abilities.

## The inception_network
A custom defined Docker bridge network named `inception_network` is created. This network isolates our containers from the host network and other docker services while allowing internal DNS resolution (e.g., WordPress connects directly to `mariadb:3306`).

## Volumes and Persistence
To prevent data loss on container recreation, Docker volumes mapping to `/home/joaolive/data` are used:
- **mariadb_data**: Persistent storage for `/var/lib/mysql`.
- **wordpress_data**: Persistent storage for WordPress assets at `/wp`.

## Environment Variables
The repository utilizes an environment file situated at `srcs/.env` to inject dynamic configuration (domain names, user roles, databases, passwords) directly into the containers. This ensures code logic is separated from authentication mechanisms. The `.gitignore` must strictly ignore this `.env` file from tracking.

## Rebuilding the Environment
If modifications are applied to Dockerfiles or scripts:
1. Rebuild images with `make build`
2. Spin them up with `make up`
3. To rebuild and erase everything including cache: `make re` (which triggers `make fclean`, wiping local data buffers and Docker System caches prior to building).
