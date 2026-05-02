---
description: Автоматическая настройка и запуск FastAPI-бэкенда
---

# Запуск Бэкенда (FastAPI)

Этот воркфлоу автоматически устанавливает зависимости и запускает сервер разработки.

// turbo-all

1. Перейди в директорию бэкенда (например, `backend/` или `app/` — зависит от структуры проекта; используй `run_command` с нужным `cwd`).
2. Проверь наличие виртуального окружения. Если его нет, создай командой `python -m venv .venv`.
3. Активируй окружение и установи зависимости:
   - **Linux/macOS:** `source .venv/bin/activate && pip install -r requirements.txt`
   - **Windows (PowerShell):** `.\.venv\Scripts\Activate.ps1; pip install -r requirements.txt`
4. Запусти сервер `uvicorn` в фоновом режиме:
   - **Linux/macOS:** `source .venv/bin/activate && uvicorn main:app --reload`
   - **Windows:** `.\.venv\Scripts\Activate.ps1; uvicorn main:app --reload`
   Оставь команду работать (используй `WaitMsBeforeAsync`).
5. Прочитай логи сервера через `command_status`, чтобы убедиться, что он стартовал без ошибок (по умолчанию порт 8000).
6. Открой `http://localhost:8000/docs` в встроенном браузере (`read_browser_page`), чтобы проверить доступность Swagger UI.
