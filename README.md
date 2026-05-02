# Шаблон ИИ-агентского проекта

Многоразовый шаблон для запуска новых проектов с ИИ-агентами на основе **3-слойной архитектуры**:

- **Слой 1 — Директива:** что делать (Markdown-СОПы в `directives/`).
- **Слой 2 — Оркестрация:** принятие решений (это сам ИИ-агент, читающий `AGENTS.md` / `GEMINI.md`).
- **Слой 3 — Исполнение:** детерминированные Python-скрипты в `execution/`.

Подробное обоснование архитектуры — в [`AGENTS.md`](./AGENTS.md) и [`GEMINI.md`](./GEMINI.md).

## Структура

```
.
├── .agent/
│   ├── skills/          ← наборы правил для ИИ (16 SKILL.md)
│   └── workflows/       ← короткие пошаговые сценарии
├── .github/workflows/   ← CI (Ruff + pytest)
├── data/                ← сырые и обработанные данные
├── directives/          ← СОПы Уровня 1
│   └── templates/       ← готовые шаблоны (bug_fix, new_feature)
├── execution/           ← Python-скрипты Уровня 3
│   ├── notebooklm_tools/
│   └── utils/           ← collector.py, logger.py
├── prompts/             ← системные / пользовательские промпты
├── tests/               ← модульные и интеграционные тесты
├── .tmp/                ← временные файлы (создаётся на запуске; в .gitignore)
├── .editorconfig
├── .env.example         ← шаблон переменных окружения
├── .gitignore
├── .pre-commit-config.yaml
├── AGENTS.md            ← инструкции для ИИ (стандарт OpenAI/Cursor/Devin)
├── GEMINI.md            ← то же самое для Gemini-агентов
├── LICENSE              ← MIT
├── Makefile             ← `make setup / lint / format / test`
├── README.md            ← этот файл
├── pyproject.toml       ← метаданные проекта + Ruff/Pytest конфиг
├── requirements.txt     ← прямые зависимости (запиннены)
└── requirements-lock.txt ← полная блокировка версий (pip freeze)
```

## Стандарт языка

**ОБЯЗАТЕЛЬНО:** все инструкции, документация, СОПы и пояснения должны быть написаны на **русском языке**. Это нерушимое правило воркспейса. Имена переменных/функций/классов в коде — на английском (PEP 8).

## Быстрый старт

### 1. Скопировать шаблон в новый проект

```bash
git clone https://github.com/barsik12312/templates.git my-new-project
cd my-new-project
rm -rf .git && git init
```

### 2. Установить зависимости

**Linux / macOS:**

```bash
make setup
```

**Windows (PowerShell):**

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install --upgrade pip
pip install -r requirements.txt
pip install -e ".[dev]"
pre-commit install
```

### 3. Настроить переменные окружения

```bash
cp .env.example .env
# отредактируй .env под свой проект
```

### 4. Поехали

Прочитай [`AGENTS.md`](./AGENTS.md) — там объяснено, как ИИ-агент должен работать в этом репо.

## Полезные команды

| Команда | Что делает |
|---|---|
| `make setup` | Создать `.venv` и установить всё |
| `make lint` | Проверить код (Ruff, без правок) |
| `make format` | Авто-фиксы и форматирование |
| `make test` | Запустить тесты |
| `make precommit` | Прогнать все pre-commit хуки |
| `make clean` | Удалить кэши и `.tmp/` |
| `make help` | Полный список целей |

## Профили зависимостей

`pyproject.toml` содержит extras для разных типов проектов:

```bash
pip install -e ".[minimal]"  # только FastAPI + httpx + pydantic
pip install -e ".[bot]"      # selenium + playwright + bs4
pip install -e ".[google]"   # google-api-python-client
pip install -e ".[dev]"      # ruff + pre-commit + pytest
```

## Лицензия

[MIT](./LICENSE) © Барсик ([barsik12312](https://github.com/barsik12312)).
