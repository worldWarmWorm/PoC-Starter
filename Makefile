.PHONY: init up down restart build it update-models tests optimize restart-optimize clean rebuild

init:
	@echo "🔧 Initializing environment..."
	@cp -n .env.example .env 2>/dev/null || true
	@if [ ! -f backend/composer.json ]; then \
		echo "📦 Installing Laravel..."; \
		mkdir -p backend; \
		docker compose run --rm app composer create-project laravel/laravel . --prefer-dist; \
		echo "✅ Laravel installed."; \
	fi
	@echo "🔌 Enabling API layer..."
	@docker compose run --rm app php artisan install:api 2>/dev/null || true
	@echo "🚀 Starting services..."
	@docker compose up -d --build
	@docker compose exec app php artisan key:generate
	@docker compose exec app php artisan migrate --force
	@echo "🎉 Project is ready! Open http://localhost:3000"

up:
	docker compose up -d

down:
	docker compose down -v

restart:
	$(MAKE) down && $(MAKE) up

build:
	docker compose build --no-cache

it:
	docker exec -it idea-starter_app bash

update-models:
	docker exec idea-starter_app php artisan ide-helper:models -RW

tests:
	docker exec idea-starter_app php artisan test

optimize:
	docker exec collection-app php artisan optimize

restart-optimize:
	$(MAKE) restart && $(MAKE) optimize

clean:
	@echo "🧹 Cleaning project-specific containers, volumes & local images..."
	@docker compose down --volumes --rmi local --remove-orphans
	@echo "📦 Removing local code artifacts..."
	@rm -rf backend frontend/node_modules backend/vendor 2>/dev/null || true
	@echo "✅ Clean complete. Run 'make init' for a fresh start."

rebuild:
	$(MAKE) clean && $(MAKE) init
