# Office Docs — DOCX and PPTX without libraries

Creates and reads DOCX/PPTX straight from OOXML with the standard library only.

## What it does

Writes and parses Word and PowerPoint files by assembling the OOXML package by hand:
`[Content_Types].xml`, rels parts, `word/document.xml`, `ppt/presentation.xml`, slides and a
slide master. No third-party libraries and no network.

- `build-docx` — paragraphs and headings from the CLI or a JSON file.
- `build-pptx` — slides with a title and bullet points.
- `read` — extracts text from docx/pptx.
- `inspect` — shows the package layout: parts, relationships, slides.

Slides are given as `Title|Bullet 1|Bullet 2`; larger documents are easier to pass as JSON
through `--spec`.

## Install

```bash
npm install -g office-docs-spru
```

Or via the skills CLI:

```bash
npx -y skills@latest add Stason1985/office-docs -g -y
```

## Usage

```bash
python3 skills/office-docs/scripts/office_docs.py build-docx --title "Отчёт" --paragraph "Первая строка" --out report.docx
python3 skills/office-docs/scripts/office_docs.py build-pptx --title "Презентация" --slide "Заголовок|Тезис" --out deck.pptx
python3 skills/office-docs/scripts/office_docs.py read report.docx
python3 skills/office-docs/scripts/office_docs.py inspect deck.pptx
python3 skills/office-docs/scripts/office_docs.py --demo
```

## Offline by design

Standard library only, no API keys, no network calls, no telemetry. Python 3.12+.

## MCP

The package ships an MCP manifest for `io.github.Stason1985/office-docs`. Mounting it in the agent registry is a separate, explicitly approved step.

## Licence

MIT. Original work, written from scratch.
