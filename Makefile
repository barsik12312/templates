# Makefile со стандартными командами шаблона.
# Использование: `make <цель>` (например, `make setup`, `make lint`).
# Полный список целей: `make help`.

.PHONY: help setup install lint format test clean precommit

VENV ?= .venv
PYTHON ?= python3
PIP := $(VENV)/bin/pip
RUFF := $(VENV)/bin/ruff
PYTEST := $(VENV)/bin/pytest
PRECOMMIT := $(VENV)/bin/pre-commit

help: ## Показать список команд
	@grep -E '^[a-zA-Z_-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-15s\033[0m %s\n", $$1, $$2}'

setup: ## Создать .venv, установить зависимости и pre-commit
	$(PYTHON) -m venv $(VENV)
	$(PIP) install --upgrade pip
	$(PIP) install -r requirements.txt
	$(PIP) install -e ".[dev]"
	$(PRECOMMIT) install

install: ## Только установить зависимости (без создания venv)
	$(PIP) install -r requirements.txt
	$(PIP) install -e ".[dev]"

lint: ## Проверить код Ruff'ом (без авто-правок)
	$(RUFF) check .
	$(RUFF) format --check .

format: ## Авто-фиксы и форматирование
	$(RUFF) check --fix .
	$(RUFF) format .

test: ## Запустить тесты
	$(PYTEST) tests/ -v

precommit: ## Прогнать все pre-commit хуки на всём репо
	$(PRECOMMIT) run --all-files

clean: ## Удалить кэши и временные файлы (НЕ трогает .venv)
	rm -rf .tmp .ruff_cache .pytest_cache .mypy_cache htmlcov .coverage
	find . -type d -name "__pycache__" -prune -exec rm -rf {} +
	find . -type d -name "*.egg-info" -prune -exec rm -rf {} +

clean-all: clean ## Полная очистка вместе с .venv
	rm -rf $(VENV)
