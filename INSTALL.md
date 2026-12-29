# Установка Office Docs — DOCX и PPTX без библиотек

## Вариант 1. skills-CLI

```bash
npx -y skills@latest add Stason1985/office-docs -g -y
```

## Вариант 2. Вручную

```bash
git clone https://github.com/Stason1985/office-docs.git
cd office-docs
python3 skills/office-docs/scripts/office_docs.py --help
python3 skills/office-docs/scripts/office_docs.py --demo
```

## Вариант 3. Через npm

```bash
npm install -g @szhmi/office-docs-spru
```

## Вариант 4. Копирование в каталог скиллов

```bash
./install.sh ~/.claude/skills/office-docs
```

Скилл работает офлайн: Python 3.12+, только стандартная библиотека.
