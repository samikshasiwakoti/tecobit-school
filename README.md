# Tecobit School Project

A production-grade WordPress environment for Tecobit School, containerized with Docker.

## Project Structure

- **config/**: Configuration files for services.
  - `php/`: Custom PHP configuration (`custom.ini`).
  - `mysql/`: Custom MySQL configuration.
- **logs/**: Log files.
  - `wordpress/`: Apache/PHP access and error logs.
  - `mysql/`: Database logs.
- **scripts/**: Utility scripts.
  - `backup.sh`: Script to backup database and uploads.
- **themes/**: Custom WordPress themes.
  - `tecobit-school/`: The main theme for the site.
- **wordpress/**: The WordPress core installation (mapped to container).
- **custom-plugins/**: Custom plugins development directory.
- **backups/**: Destination for backup scripts.

## Getting Started

1. **Start the environment**:
   ```bash
   docker-compose up -d
   ```

2. **Access the site**:
   - Site: [http://localhost:9000](http://localhost:9000)
   - phpMyAdmin: [http://localhost:9001](http://localhost:9001)

3. **Check Logs**:
   Logs are available in the `logs/` directory.

## Development

- **Theme Development**: Edit files in `themes/tecobit-school`. Changes reflect immediately.
- **Configuration**: Edit `config/php/custom.ini` for PHP settings. Restart container to apply: `docker-compose restart wordpress`.