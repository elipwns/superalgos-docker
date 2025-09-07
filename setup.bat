@echo off
echo Setting up Superalgos Docker Environment...

REM Create directory structure
echo Creating directories...
if not exist "data" mkdir data
if not exist "workspaces" mkdir workspaces
if not exist "secrets" mkdir secrets
if not exist "logs" mkdir logs

REM Initialize git submodules
echo Initializing git submodules...
git submodule init
git submodule update --recursive

REM Start Docker container
echo Starting Superalgos container...
docker-compose up -d

echo.
echo Setup complete!
echo.
echo Access Superalgos at: http://localhost:34248
echo View logs with: docker-compose logs -f
echo.
echo Don't forget to:
echo 1. Copy your API keys to the secrets/ folder
echo 2. Configure your exchange connections
echo 3. Set up your user profile
echo.
pause