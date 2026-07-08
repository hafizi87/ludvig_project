@echo off
REM README.cmd — helper for using the docker-compose.yml in this project
REM Location of the compose file (relative to project root)
set COMPOSE_FILE=jenkins_local\team-jenkins-setup\docker-compose.yml

:display_usage
echo.
echo Usage: %~n0 [up^|down^|build^|logs^|ps]
echo.
echo Examples:
echo   %~n0 up      - start services (detached)
echo   %~n0 down    - stop and remove containers/networks
echo   %~n0 logs    - follow logs
echo   %~n0 build   - build images
echo   %~n0 ps      - list containers for this compose file
echo.
echo The compose file is: %COMPOSE_FILE%
echo Check jenkins_local\team-jenkins-setup\.env and update it before starting.
echo.
echo Press any key to continue or CTRL+C to cancel...
pause >nul

nif "%1"=="" goto :end

nset ACTION=%1

nREM Prefer "docker compose" (v2); fall back to docker-compose if needed
where docker >nul 2>&1
nif errorlevel 1 (
  echo Docker not found in PATH. Please install Docker and try again.
  goto :end
)

nREM Build the command base
nset CMD_BASE=docker compose -f "%COMPOSE_FILE%"

nREM If user has only docker-compose (v1) the previous will fail; the script will try both when running

nif /I "%ACTION%"=="up" (
  echo Starting services using %CMD_BASE% up -d
  %CMD_BASE% up -d || docker-compose -f "%COMPOSE_FILE%" up -d
  goto :end
)
if /I "%ACTION%"=="down" (
  echo Stopping services using %CMD_BASE% down
  %CMD_BASE% down || docker-compose -f "%COMPOSE_FILE%" down
  goto :end
)
if /I "%ACTION%"=="build" (
  echo Building images using %CMD_BASE% build
  %CMD_BASE% build || docker-compose -f "%COMPOSE_FILE%" build
  goto :end
)
if /I "%ACTION%"=="logs" (
  echo Tailing logs using %CMD_BASE% logs -f
  %CMD_BASE% logs -f || docker-compose -f "%COMPOSE_FILE%" logs -f
  goto :end
)
if /I "%ACTION%"=="ps" (
  echo Listing containers using %CMD_BASE% ps
  %CMD_BASE% ps || docker-compose -f "%COMPOSE_FILE%" ps
  goto :end
)

necho Unknown action: %ACTION%
goto :display_usage

n:end
echo Done.
exit /B 0