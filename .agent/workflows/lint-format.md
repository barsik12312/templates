---
description: Автоматическое форматирование и проверка качества кода (Python)
---

# Линтинг и Форматирование (Python)

Этот воркфлоу запускает Ruff (линтер + форматтер) — единый современный инструмент, заменяющий связку `black + isort + flake8`. Конфиг лежит в `pyproject.toml`.

// turbo-all

1. Активируй окружение:
   - **Linux/macOS:** `source .venv/bin/activate`
   - **Windows (PowerShell):** `.\.venv\Scripts\Activate.ps1`
2. Убедись, что Ruff установлен: `pip install ruff` (или поставится из `requirements.txt`/`pyproject.toml [project.optional-dependencies] dev`).
3. Сортировка импортов и автофиксы: `ruff check --fix .`
4. Форматирование (стиль аналогичен Black): `ruff format .`
5. Финальная проверка без авто-правок: `ruff check . && ruff format --check .`
6. Выведи отчёт: какие файлы изменились и какие предупреждения остались.

> Альтернатива: использовать `make format` / `make lint`, если в проекте есть `Makefile`.
