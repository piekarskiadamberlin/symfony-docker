# SymfonyAI

A modern Symfony development environment powered by Docker, featuring a streamlined setup for rapid application building with PHP 8.2 and PostgreSQL.

![Symfony](https://img.shields.io/badge/Symfony-7.4-000000?style=for-the-badge&logo=symfony)
![PHP](https://img.shields.io/badge/PHP-8.2-777BB4?style=for-the-badge&logo=php)
![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?style=for-the-badge&logo=postgresql)
![Doctrine](https://img.shields.io/badge/Doctrine-ORM-FFAC45?style=for-the-badge&logo=doctrine)

## 🚀 Features

- **PHP 8.2 FPM** with essential extensions (intl, soap, pdo_mysql, bcmath, curl, xdebug).
- **Symfony CLI** & **Composer 2.2** pre-installed.
- **Nginx** optimized for Symfony.
- **PostgreSQL 17** database.
- **Auto-Installation**: Automatically bootstraps a Symfony skeleton if the `app/src` directory is missing.
- **Dynamic Configuration**: Fully parameterized environment via `.env` file.

## 🛠 Setup

1. **Clone the repository:**
   ```bash
   git clone <your-repo-url>
   cd SymfonyAI
   ```

2. **Configure Environment:**
   Copy the template and adjust `COMPOSE_PROJECT_NAME` and `APP_PATH_HOST` for each separate application:
   ```bash
   cp .env.dist .env
   ```
   *To run multiple apps, ensure each has a unique `COMPOSE_PROJECT_NAME`, `NGINX_PORT`, and `DB_PORT` in its `.env` file.*

   **Git Integration:**
   If you want to clone an existing Symfony project:
   1. Set `APP_PATH_HOST` to your desired folder (e.g., `./my-app`).
   2. Set `GIT_REPO` to your repository URL.
   3. Start Docker. The entrypoint will automatically clone the repo and run `composer install`.

3. **Build and Start:**
   ```bash
   docker-compose up -d --build
   ```
   The application will be available at `http://localhost:9096` (default).

---

## 📖 Usage & Commands

### Docker Access
Access the PHP container:
```bash
docker exec -it symfonyai bash
```

### Symfony Reinstallation
If you need to wipe the `app` folder and start fresh with a new Symfony skeleton:
```bash
docker exec -it symfonyai reinstall-symfony.sh
```

### Database & Migrations
```bash
# Generate a migration
docker exec -it symfonyai php bin/console make:migration

# Execute migrations
docker exec -it symfonyai php bin/console doctrine:migrations:migrate

# Update schema directly (Development only)
docker exec -it symfonyai php bin/console doctrine:schema:update --force

# Load fixtures
docker exec -it symfonyai php bin/console doctrine:fixtures:load
```

### Assets & Translations
```bash
# Compile assets
docker exec -it symfonyai php bin/console asset-map:compile

# Update translations
docker exec -it symfonyai php bin/console translation:extract --force de --domain messages --format yaml
```

### Entities
```bash
# Regenerate entities
docker exec -it symfonyai php bin/console make:entity --regenerate
```

---

## 🔧 Troubleshooting

### Server Permissions & Composer
If you encounter memory issues during installation:
```bash
COMPOSER_MEMORY_LIMIT=-1 php composer.phar install
```

### Messenger / Cronjobs
Example for consuming async messages:
```bash
php bin/console messenger:consume async --no-interaction
```

---

## 🏷️ Tags
`symfony` `doctrine` `postgresql` `docker-compose` `php8.2` `skeleton` `api` `backend`