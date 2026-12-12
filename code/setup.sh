
#!/usr/bin/env bash
set -Eeuo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
APP_DIR="$SCRIPT_DIR/laravel"

cd "$SCRIPT_DIR"

echo "======================================"
echo " Task Tracker API - Project Setup"
echo "======================================"

# Check required tools
command -v docker >/dev/null 2>&1 || {
    echo "ERROR: Docker is not installed or not in PATH."
    exit 1
}

docker info >/dev/null 2>&1 || {
    echo "ERROR: Start Docker Desktop before continuing."
    exit 1
}

docker compose version >/dev/null 2>&1 || {
    echo "ERROR: Docker Compose is unavailable."
    exit 1
}

# Create Docker environment file
if [ ! -f .env ]; then
    if [ ! -f env.example ]; then
        echo "ERROR: env.example is missing."
        exit 1
    fi
    cp env.example .env
fi

# Create Laravel application if needed
if [ ! -f "$APP_DIR/artisan" ]; then
    echo "Creating Laravel 13..."
    docker run --rm \
        -v "$SCRIPT_DIR:/app" \
        -w /app \
        composer:2 \
        create-project laravel/laravel laravel "^13.0"
fi

# Install Sanctum if needed
if [ ! -d "$APP_DIR/vendor/laravel/sanctum" ]; then
    echo "Installing Sanctum..."
    docker run --rm \
        -v "$APP_DIR:/app" \
        -w /app \
        composer:2 \
        require laravel/sanctum
fi

# Configure Laravel database settings
set_env_value() {
    local key="$1"
    local value="$2"

    if grep -q "^${key}=" "$APP_DIR/.env"; then
        sed -i "s|^${key}=.*|${key}=${value}|" "$APP_DIR/.env"
    else
        printf '\n%s=%s\n' "$key" "$value" >> "$APP_DIR/.env"
    fi
}

set_env_value DB_CONNECTION mysql
set_env_value DB_HOST mysql
set_env_value DB_PORT 3306
set_env_value DB_DATABASE task_tracker
set_env_value DB_USERNAME taskuser
set_env_value DB_PASSWORD taskpass123
set_env_value SESSION_DRIVER file

# Build and start Docker services
echo "Building and starting Docker containers..."
docker compose up -d --build --wait

# Install Laravel API support inside the PHP container
if [ ! -f "$APP_DIR/routes/api.php" ]; then
    echo "Installing Laravel API support..."
    docker compose exec -T php php artisan install:api --no-interaction
fi

# Copy the submitted API implementation into Laravel
echo "Copying Task Tracker API files..."
cp -R "$SCRIPT_DIR/api-src/." "$APP_DIR/"

# Prepare writable directories
echo "Preparing Laravel storage..."
docker compose exec -T php sh -c \
    "mkdir -p storage/framework/cache/data storage/framework/sessions storage/framework/views storage/logs bootstrap/cache && chmod -R 777 storage bootstrap/cache"

# Generate application key if missing
if ! grep -q '^APP_KEY=base64:' "$APP_DIR/.env"; then
    docker compose exec -T php php artisan key:generate --force
fi

# Clear configuration cache
docker compose exec -T php php artisan config:clear

# Run migrations and seed sample data
echo "Running database migrations and seeders..."
docker compose exec -T php php artisan migrate --seed --force

echo
echo "======================================"
echo " SETUP COMPLETED SUCCESSFULLY"
echo "======================================"
echo "API: http://localhost:8000/api"
echo "Browser test client: http://localhost:8000/test_client.html"
echo
echo "Demo login:"
echo "Email: demo@example.com"
echo "Password: password123"
echo
echo "Stop containers with: docker compose down"
echo "======================================"
