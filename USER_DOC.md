# Inception User Documentation

## Services Provided
This stack provides a fully functional WordPress website running behind an NGINX web server, with a MariaDB database for fast and reliable data storage. All traffic is securely served over HTTPS using TLSv1.3.

## Starting and Stopping the Project
You can easily control the project utilizing the provided `Makefile`.

* **To start the project:** run `make` or `make up`. This will build the containers and start them in the background.
* **To stop the project:** run `make down`. This stops the containers without deleting your data.
* **To completely clean the project:** run `make clean` to remove containers, images, and standard volumes. If you want a deep clean including local mapped data, run `make fclean`.

## Accessing the Website
Open your web browser and navigate to `https://joaolive.42.fr`. Note that since this uses a self-signed certificate, your browser will show a security warning. You can safely click "Advanced" and "Proceed".

## WordPress Admin Panel
To manage the website, access the WordPress Admin dashboard at `https://joaolive.42.fr/wp-admin/`.
Log in using the Administrator credentials defined in the environment file.

## Where Credentials are Stored
All sensitive information, including passwords and database users, is safely kept inside the `.env` file located in `srcs/.env`. Make sure to never share this file publicly or commit it to GitHub.

## Verifying Containers
You can check if your containers are running correctly by executing:
```bash
docker compose -f srcs/docker-compose.yml ps
```
Or simply:
```bash
docker ps
```
You should see three running containers: `nginx`, `wordpress`, and `mariadb`.
