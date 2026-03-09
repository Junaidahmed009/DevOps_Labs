Dockerizing a Two-Tier Application (Flask + MySQL)
Project Overview

This project demonstrates how to containerize a two-tier web application using Docker and Docker Compose.

The application consists of two main components:

Backend	Flask (Python)	Handles web requests and application logic
Database	MySQL	Stores application data

The goal of this project is to:

Containerize the Flask application using a Dockerfile
Run Flask and MySQL in separate containers
Connect both containers using a Docker network
Automate the setup using Docker Compose
Push the application image to Docker Hub

1. Infrastructure Setup

First, an EC2 instance was created to run the project.

Steps performed:

Launch an EC2 instance

Connect to the instance via SSH from the local terminal

2. Creating the Dockerfile

A Dockerfile is used to build a Docker image containing:

Application code

Dependencies

Required system libraries

Runtime configuration

you can check the Dockerfile for further information

3. Building the Docker Image

The Docker image was built using the following command:
docker build -t flaskapp .  #builds the docker image assigns the image a tag/name and uses current directory as build

4. Running the Flask Container
docker run -d -p 5000:5000 flaskapp

error:
Can't connect to local server through socket '/run/mysqld/mysqld.sock'

The Flask container was running
The MySQL container was not running
Since the Flask application depends on MySQL, it could not establish a database connection.

5. Creating network
 creating network so that both containers will be in same network and communicate with each other. but in docker_compose itcreates auto network we dont have to specifically create that. 
 
5. Running the MySQL Container

docker run -d \
--name mysql \
-p 3306:3306 \
--network twotier \
-e MYSQL_DATABASE=mydb \
-e MYSQL_USER=admin \
-e MYSQL_PASSWORD=admin \
-e MYSQL_ROOT_PASSWORD=admin \
mysql:5.7


6. Running the Flask Container

docker run -d \
-p 5000:5000 \
--network twotier \
-e MYSQL_HOST=mysql \
-e MYSQL_USER=admin \
-e MYSQL_PASSWORD=admin \
-e MYSQL_DB=mydb \
flaskapp:latest

7. Pushing Image to Docker Hub

do docker login in terminal to use hub for pushing images.
First tag the image:
docker tag appname dockeraccountname/flask:latest
then push it:
docker push dockeraccountname/flask:latest

8. Automating Deployment Using Docker Compose

before that kill all containers.

Running containers manually can be complex.
Docker Compose allows running multi-container applications with a single command.

you can check the further details inside the docker_compose.yml file so that i used 

used the image i pushed to hub
health checks
persistant storage
initilized database

docker compose up -d

9. Extra tips to improve more

Use Multi-Stage Docker Builds
This reduces image size and improves security.

Use Environment Files instaeed of writing in compose.

Add Restart Policies

Add Logging and Monitoring

Example tools:

Prometheus

Grafana

ELK Stack


CI/CD Pipeline

Automate builds using:

GitHub Actions

Jenkins

GitLab CI















