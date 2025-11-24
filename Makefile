# Zain PyPOS V1.0 2026 - Makefile

.PHONY: help build up down restart logs clean install test migrate createsuperuser shell dbshell

# Default target
help: ## Show this help message
	@echo "Zain PyPOS V1.0 2026 - Available commands:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "  %-20s %s\n", $$1, $$2}'

# Development commands
build: ## Build all Docker containers
	docker-compose build

up: ## Start all services
	docker-compose up -d

down: ## Stop all services
	docker-compose down

restart: ## Restart all services
	docker-compose restart

logs: ## Show logs from all services
	docker-compose logs -f

logs-backend: ## Show backend logs only
	docker-compose logs -f backend

logs-frontend: ## Show frontend logs only
	docker-compose logs -f frontend

logs-db: ## Show database logs only
	docker-compose logs -f db

# Cleanup commands
clean: ## Remove all containers, volumes, and images
	docker-compose down -v --rmi all

clean-volumes: ## Remove all volumes (WARNING: This will delete your data!)
	docker-compose down -v

# Backend commands
migrate: ## Run Django migrations
	docker-compose exec backend python manage.py migrate

makemigrations: ## Create new Django migrations
	docker-compose exec backend python manage.py makemigrations

createsuperuser: ## Create Django superuser
	docker-compose exec backend python manage.py createsuperuser

shell: ## Open Django shell
	docker-compose exec backend python manage.py shell

dbshell: ## Open database shell
	docker-compose exec db psql -U postgres -d zainpos

collectstatic: ## Collect Django static files
	docker-compose exec backend python manage.py collectstatic --noinput

test-backend: ## Run Django tests
	docker-compose exec backend python manage.py test

# Frontend commands
install-frontend: ## Install frontend dependencies
	docker-compose exec frontend npm install

test-frontend: ## Run frontend tests
	docker-compose exec frontend npm test

build-frontend: ## Build frontend for production
	docker-compose exec frontend npm run build

# Database commands
backup-db: ## Backup database to file
	docker-compose exec db pg_dump -U postgres zainpos > backup_$(shell date +%Y%m%d_%H%M%S).sql

restore-db: ## Restore database from file (usage: make restore-db FILE=backup.sql)
	docker-compose exec -T db psql -U postgres zainpos < $(FILE)

# Production commands
prod-build: ## Build for production
	docker-compose -f docker-compose.prod.yml build

prod-up: ## Start production environment
	docker-compose -f docker-compose.prod.yml up -d

prod-down: ## Stop production environment
	docker-compose -f docker-compose.prod.yml down

# Utility commands
status: ## Show status of all services
	docker-compose ps

health: ## Check health of all services
	@echo "Checking backend health..."
	@curl -s http://localhost:8000/health/ | head -n 5
	@echo "\nChecking frontend..."
	@curl -s -I http://localhost:3000 | head -n 1

update: ## Update all dependencies
	docker-compose exec backend pip install -r requirements.txt --upgrade
	docker-compose exec frontend npm update

# Quick development setup
dev-setup: ## Complete development setup (build, migrate, create superuser)
	@echo "Setting up development environment..."
	make build
	make up
	@echo "Waiting for services to be ready..."
	sleep 10
	make migrate
	@echo "Development environment is ready!"
	@echo "Frontend: http://localhost:3000"
	@echo "Backend: http://localhost:8000"
	@echo "Admin: http://localhost:8000/admin"