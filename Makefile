.PHONY: help dev lint test format build deploy dashboard clean

help:  ## Show this help
	@egrep -h '\\s##\\s' $(MAKEFILE_LIST) | awk 'BEGIN {FS = \":.*?## \"} {printf \"\\033[36m%-20s\\033[0m %s\\n\", $$1, $$2}'

dev:  ## Start development server (auto-detect project type)
	@echo \"🌲 Starting dev...\"
	@if [ -f package.json ]; then \
		npm ci &amp;&amp; npm run dev; \
	elif command -v uv &gt;/dev/null 2&amp;&amp; [ -f pyproject.toml ]; then \
		uv sync &amp;&amp; uv run --reload; \
	elif [ -f go.mod ]; then \
		go mod tidy &amp;&amp; go run .; \
	else \
		echo \"No supported project type detected. Add package.json, pyproject.toml, or go.mod\"; \
		exit 1; \
	fi

lint:  ## Lint all files
	pre-commit run --all-files || (echo \"Install pre-commit hooks: pre-commit install\" &amp;&amp; exit 1)

test:  ## Run tests (auto-detect)
	@if [ -f package.json ]; then npm test; \
	elif [ -f pyproject.toml ]; then uv run pytest; \
	elif [ -f go.mod ]; then go test ./...; \
	else echo \"No tests configured\"; fi

format:  ## Format code
	pre-commit run --all-files ruff-format eslint trailing-whitespace || true

build:  ## Build for production
	@if [ -f package.json ]; then npm run build; \
	elif [ -f pyproject.toml ]; then uv build; \
	else echo \"No build target\"; fi

dashboard:  ## Trigger dashboard update
	gh workflow run update-dashboard.yml --repo AXOVIA-ASPEN/project-dashboard-template || echo \"Dashboard action not configured\"

clean:  ## Clean build artifacts
	rm -rf node_modules dist build .pytest_cache target

deploy:  ## Deploy to GitHub Pages or Docker (customize)
	@echo \"Customize deploy for your project\"
	git add -A &amp;&amp; git commit -m \"Deploy\" &amp;&amp; git push