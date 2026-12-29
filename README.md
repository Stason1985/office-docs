# Office Docs — DOCX и PPTX без библиотек

Создаёт и читает DOCX/PPTX напрямую из OOXML: стандартная библиотека, без python-docx и python-pptx.

## Что делает

Пишет и разбирает файлы Word и PowerPoint, собирая OOXML-пакет вручную: `[Content_Types].xml`,
rels-части, `word/document.xml`, `ppt/presentation.xml`, слайды и мастер-слайд. Никаких
внешних библиотек и никакой сети.

- `build-docx` — абзацы и заголовки из CLI или JSON-файла.
- `build-pptx` — слайды с заголовком и тезисами.
- `read` — достаёт текст из docx/pptx.
- `inspect` — состав пакета: части, связи, слайды.

## Формат входных данных

`--paragraph` можно повторять; для PPTX слайд задаётся как `Заголовок|Тезис 1|Тезис 2`.
Для больших документов удобнее JSON: `{"title": ..., "paragraphs": [...]}` в `--spec`.

## Установка

```bash
npm install -g office-docs-spru
```

Или через skills-CLI:

```bash
npx -y skills@latest add Stason1985/office-docs -g -y
```

## Использование

```bash
python3 skills/office-docs/scripts/office_docs.py build-docx --title "Отчёт" --paragraph "Первая строка" --out report.docx
python3 skills/office-docs/scripts/office_docs.py build-pptx --title "Презентация" --slide "Заголовок|Тезис" --out deck.pptx
python3 skills/office-docs/scripts/office_docs.py read report.docx
python3 skills/office-docs/scripts/office_docs.py inspect deck.pptx
python3 skills/office-docs/scripts/office_docs.py --demo
```

## Офлайн по умолчанию

Только стандартная библиотека Python 3.12+, без ключей, без сетевых вызовов и телеметрии.

## MCP

В пакете есть манифест MCP для `io.github.Stason1985/office-docs`. Монтирование в реестр агентов — отдельный согласуемый шаг.

## Лицензия

MIT. Оригинальная работа, написана с нуля.
