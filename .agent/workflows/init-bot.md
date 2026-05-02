---
description: Инициализация нового проекта для веб-скрапинга или Telegram бота
---

# Создание нового Бота (Scraper / Telegram)

Используйте этот воркфлоу, когда хотите начать новый проект с ботом. Структура папок и базовый код, устойчивый к ошибкам, создаются автоматически.

1. Запроси у пользователя название для нового бота/папки.
2. Создай проектную директорию с этим названием.
3. Внутри директории создай `.env` из шаблона `.env.example` (с переменными `TELEGRAM_TOKEN=`, `PROXY_URL=`, `HEADLESS_MODE=true`).

// turbo

4. Создай виртуальное окружение и установи базовые библиотеки:
   - **Linux/macOS:**
     ```bash
     python -m venv .venv && source .venv/bin/activate && pip install requests beautifulsoup4 python-dotenv selenium loguru
     ```
   - **Windows (PowerShell):**
     ```powershell
     python -m venv .venv; .\.venv\Scripts\Activate.ps1; pip install requests beautifulsoup4 python-dotenv selenium loguru
     ```

5. Создай файл `main.py` с базовой структурой:
    - Настройка логгера (`loguru`).
    - Загрузка `dotenv`.
    - Блок `try/except` в главной функции (self-healing-паттерн).
    - Базовая обработка прокси и `HEADLESS_MODE` (если это веб-скрапер).
6. Выведи пользователю сообщение об успешном создании проекта и предложи заполнить `.env`.
