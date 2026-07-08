Project README — How to use the docker-compose.yml

Overview

This project includes a docker-compose.yml used to run the local services. The compose file is located at:

jenkins_local/team-jenkins-setup/docker-compose.yml

There is also an .env file in the same directory (jenkins_local/team-jenkins-setup/.env) — check and update it before starting the stack.

Prerequisites

- Docker (Desktop or Engine) installed and running
- Docker Compose v2 (as a plugin) or docker-compose v1. Examples below show both forms ("docker compose" and "docker-compose").

Quick start (macOS / Linux)

Open a terminal at the project root and run:

# Start the services in detached mode
docker compose -f ./jenkins_local/team-jenkins-setup/docker-compose.yml up -d

# OR (if your system uses docker-compose v1)
docker-compose -f ./jenkins_local/team-jenkins-setup/docker-compose.yml up -d

# To view logs
docker compose -f ./jenkins_local/team-jenkins-setup/docker-compose.yml logs -f

# To stop and remove containers, networks and default volumes
docker compose -f ./jenkins_local/team-jenkins-setup/docker-compose.yml down

Common commands

- Build images (if needed):
  docker compose -f ./jenkins_local/team-jenkins-setup/docker-compose.yml build

- Recreate containers (pull latest images, rebuild, and recreate):
  docker compose -f ./jenkins_local/team-jenkins-setup/docker-compose.yml up -d --build

- Show running containers from the compose file:
  docker compose -f ./jenkins_local/team-jenkins-setup/docker-compose.yml ps

Notes

- If you modify the .env file, re-create the stack so services pick up changes (docker compose down && docker compose up -d).
- If using Docker Desktop on Windows, the same "docker compose" commands work in PowerShell and CMD.

README.cmd (Windows)

A companion README.cmd file is included at the project root. It prints this guidance and can also be used to run common compose actions from CMD. Usage:

README.cmd [up|down|build|logs|ps]

Replace the action with the desired command. Running without arguments prints the usage and helpful examples.

If you need any additional commands or a different default path for the compose file, tell me what you'd like and I can update these files.