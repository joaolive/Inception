# Inception

*This project has been created as part of the 42 curriculum by joaolive*

## Overview
Inception is a system administration project that focuses on deploying a small infrastructure using Docker Compose. The goal is to set up a robust, multi-container architecture composed of an NGINX web server, a WordPress site, and a MariaDB database, all running in their own separate containers.

## Architecture
- **NGINX**: Acts as the sole entrypoint to our infrastructure, serving the WordPress site over HTTPS (TLSv1.3 only).
- **WordPress**: Runs via PHP-FPM, processing PHP scripts for the website. Connected to the MariaDB container.
- **MariaDB**: Stores all the data for WordPress.
- **Network**: All containers communicate through a custom bridge network called `inception_network`.
- **Volumes**: Data persistence for MariaDB and WordPress is handled via local Docker volumes mapped to `/home/joaolive/data/`.

## How to Run

1. Make sure you have Docker and Docker Compose installed.
2. Initialize the project with:
   ```bash
   make
   ```
   Or standard commands:
   ```bash
   make up
   make down
   make clean
   make fclean
   ```

## Resources / Explanations
- **VM vs Docker**: Virtual Machines emulate a whole OS, whereas Docker virtualizes the OS kernel, allowing lightweight and isolated containers.
- **Secrets vs Env Variables**: Secrets are handled via Docker Secrets (encrypted and injected) but for this project we use Env Variables via a `.env` file for simplicity, ensuring it is never committed to Git.
- **Docker Network vs Host Network**: A custom Docker Network provides internal DNS isolation between containers. `network: host` removes isolation.
- **Docker Volumes vs Bind Mounts**: Volumes are completely managed by Docker, whereas bind mounts rely on the specific host directory structure and permissions. Volumes are generally better for database persistence.

### Use of AI tools

AI tools were used as a **learning and support resource** during the development of this project. Specifically:

- To assist in structuring and creating the `Dockerfile`.
- To help write and refine the scripts used for the container's entrypoint.
- To review the overall project structure and validate configurations.

All final solutions and configurations were fully understood and manually validated by the student. AI was not used to directly build the infrastructure without comprehension, but rather as a complementary educational aid.

