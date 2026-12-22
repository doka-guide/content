---
title: "`::scroll-marker-group`"
description: "Собираем маркеры прокрутки в группу и ставим её до или после контейнера."
baseline:
  - group: scroll-markers
    features:
      - css.selectors.scroll-marker-group
      - css.properties.scroll-marker-group
authors:
  - doka-dog
keywords:
  - карусель
  - слайдер
  - маркеры прокрутки
  - точки карусели
related:
  - css/scroll-marker
  - css/scroll-snap-type
  - css/scroll-behavior
tags:
  - doka
  - placeholder
---

## Кратко

Псевдоэлемент `::scroll-marker-group` — это контейнер для маркеров прокрутки [`::scroll-marker`](/css/scroll-marker/). Его создаёт свойство с тем же именем, `scroll-marker-group`.

```css
.carousel {
  overflow-x: auto;
  scroll-marker-group: after;
}

.carousel::scroll-marker-group {
  display: flex;
  justify-content: center;
  gap: 8px;
  height: 16px;
}
```

## Как пишется

Свойство `scroll-marker-group` задают контейнеру с прокруткой:

- `none` — группы маркеров нет (значение по умолчанию);
- `before` — группа стоит перед контейнером;
- `after` — группа стоит после контейнера.

К `before` и `after` можно добавить режим. С `links` маркеры ведут себя как ссылки, с `tabs` — как вкладки.
