# Jenkins with Docker Compose

## 1. Modify the environment file if needed

Open [.env](.env) and update the values if you want different ports or settings.

Example:

```env
JENKINS_HTTP_PORT=8080
JENKINS_AGENT_PORT=50000
```

## 2. Run Docker Compose

From the project folder, start the container with:

```bash
docker compose --env-file .env up -d
```

## 3. Check that the container is running

```bash
docker compose ps
```

## 4. Check the container logs

```bash
docker compose logs -f
```

## 5. Open Jenkins locally

Open your web browser and go to:

```text
http://localhost:8080
```

If you changed the HTTP port in [.env](.env), use that port instead.

## 6. Stop the stack when you are done

```bash
docker compose down
```
