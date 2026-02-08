.PHONY: run start open help test format

PORT ?= 5050

help:
	@echo "Available targets:"
	@echo "  make run     - Start server and open dashboard in browser (default)"
	@echo "  make start   - Start server without opening browser"
	@echo "  make open    - Open dashboard in browser (server must be running)"
	@echo "  make test    - Run tests with pytest"
	@echo "  make format  - Run pre-commit ruff-format"
	@echo "  make help    - Show this help message"

run:
	@echo "Starting bcfeed server on port $(PORT)..."
	uv run python -m bcfeed.bcfeed --port $(PORT)

start:
	@echo "Starting bcfeed server on port $(PORT) without browser..."
	uv run python -m bcfeed.bcfeed --port $(PORT) --no-browser

open:
	@echo "Opening dashboard in browser..."
	@open http://localhost:$(PORT)/dashboard 2>/dev/null || xdg-open http://localhost:$(PORT)/dashboard 2>/dev/null || echo "Please open http://localhost:$(PORT)/dashboard in your browser"

test:
	uv run pytest .

format:
	pre-commit run ruff-format .
