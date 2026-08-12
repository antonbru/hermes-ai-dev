# Hermes AI-Dev Framework

[![skills.sh](https://skills.sh/badge/antonbru/hermes-ai-dev)](https://skills.sh/antonbru/hermes-ai-dev)

> AI-First методология разработки для [Hermes Agent](https://github.com/nousresearch/hermes-agent): **user-spec планирование → evidence-gated ревью → пропорциональное выполнение**.
>
> Адаптация [molyanov-ai-dev](https://github.com/pavel-molyanov/molyanov-ai-dev) (MIT © Павел Молянов) с учётом особенностей Hermes.

![Hermes AI-Dev Framework](banner.png)


Практическая методология разработки ПО с помощью Hermes Agent: пропорциональное планирование
(user-spec), база знаний проекта, сфокусированные скиллы выполнения и ревью только при наличии
доказательств — без прогона каждой задачи через один тяжёлый конвейер.

## Зачем

Классические скиллы раздуваются: много церемоний, много токенов, и модель иногда делает хуже,
чем вообще без скилла. Этот фреймворк держит скиллы **короткими и пропорциональными**:

- Мелкая понятная правка → делаем сразу (execution-скилл).
- Фича, требующая согласования → `user-spec-planning` → одобрение → реализация → финализация.
- Новый проект → `project-initialization` → база знаний → фичи или ad-hoc работа.

## Скиллы

| Скилл | Назначение |
|---|---|
| [user-spec-planning](skills/user-spec-planning/) | Адаптивное интервью → исследование кода → `user-spec.md` простым языком → одобрение → реализация |
| [evidence-gated-review](skills/evidence-gated-review/) | Ревью кода/вёрстки/доков/тестов только при наличии доказательств — без «для галочки» |
| [proportional-execution](skills/proportional-execution/) | Маршрутизация задач по размеру: наименьший подходящий путь |
| [project-knowledge](skills/project-knowledge/) | Долговечные факты проекта: архитектура, деплой, паттерны, UX-правила |

## Установка

### Через Skills Hub Hermes (рекомендуется)

```bash
hermes skills tap add antonbru/hermes-ai-dev
hermes skills search user-spec-planning   # найти наши скиллы
hermes skills install user-spec-planning  # установить скилл
```

### Через git clone

```bash
git clone https://github.com/antonbru/hermes-ai-dev.git
cd hermes-ai-dev
bash scripts/install.sh
# Копирует skills/ в ~/.hermes/skills/ (личные скиллы Hermes)
```

### Через skills.sh (Vercel, работает для любого агента)

```bash
npx skills add antonbru/hermes-ai-dev
```

Или скопировать один скилл вручную:

```bash
cp -r skills/user-spec-planning ~/.hermes/skills/software-development/
```

## Как это работает

### Выбираем наименьший путь

| Задача | Процесс |
|---|---|
| Мелкая понятная правка | Соответствующий execution-скилл напрямую |
| Фича, требующая согласования | `user-spec-planning` → одобрение → реализация → финализация |
| Новый проект | `project-initialization` → база знаний → фичи |
| Ревью/аудит | Соответствующий review-скилл, без изменения артефакта |

### Жизненный цикл запланированной фичи

```
user-spec-planning → явное одобрение → реализация одобренного спека
→ проверенная реализация → evidence-gated ревью → финализация
```

1. **Интервью** — 3-4 вопроса за раз, столько раундов, сколько нужно. Каждый вопрос/ответ
   сохраняется дословно. Слабый ответ оспариваем один раз, затем двигаемся дальше.
2. **Research** — изучаем кодовую базу, фиксируем доказательства в `work/{feature}/code-research.md`.
3. **User-spec** — заполняем шаблон на языке пользователя: Что / Зачем / Ожидаемое поведение /
   Критерии приёмки / Ограничения / Риски.
4. **Валидация** — встроенные проверки полноты, адекватности и скептик-проверка фактов
   (без 15 отдельных субагентов — три чек-листа в одном скилле).
5. **Одобрение** — явное согласие пользователя, статус `approved`, затем реализация.

### Evidence-gated ревью

Ревью запускается только когда есть что проверять по факту (дифф кода, отрисованная страница,
вывод тестов, документ). Ревьювер сообщает находки с доказательствами, никогда — «одобрено
для формы».

## Шаблоны

- [user-spec.md.template](templates/user-spec.md.template)
- [decisions.md.template](templates/decisions.md.template)
- [interview.yml.template](templates/interview.yml.template)

## Лицензия

[MIT](LICENSE) © 2026 Антон Белицкий — адаптация [molyanov-ai-dev](https://github.com/pavel-molyanov/molyanov-ai-dev) (MIT © Павел Молянов).
